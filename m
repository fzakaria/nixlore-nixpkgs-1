From: "sunsetkookaburra" <sunsetkookaburra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_`libfprint-2-tod1-broadcom`_5.12.018_?= =?utf-8?q?=E2=86=92_6.1.26?=
Date: Thu, 05 Jun 2025 03:17:12 +0000
Message-ID: <343133.c2942608550@nixpkgs.nixlore.dev>
In-Reply-To: <343133@nixpkgs.nixlore.dev>
References: <343133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343133#issuecomment-2942608550
X-GitHub-Login: sunsetkookaburra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks @pitkling for your work on packaging the driver. It's actually been my gateway into NixOS as a whole because of the trouble I had getting the fingerprint to work on my Latitude 5300 on both Arch and Ubuntu and how stupidly easy it was on NixOS.

I don't have one of the new devices, but tried the fork (at [20c9b14](https://github.com/pitkling/nixpkgs/commit/20c9b14908f30da68dd4dd1681a9578fec23c93e)) with my `0a5c:5843` because the driver wouldn't work upon waking from S3 deep suspend without a reboot.

(For anyone else looking to try, I extracted the package into a /etc/nixos/pkgs directory so I could get to it in `configuration.nix`)

```nix
services.fprintd.tod.driver = (pkgs.callPackage "./pkgs/libfprint-2-tod1-broadcom/package.nix" {});
```

I discovered (regardless of the S3 issue) the driver wasn't working for me from the `jammy` branch at all because the SBI/otp files are under the `cv3`/`cv3plus` directories and it was still looking for the normal `/var/lib/fprint/fw/bcmsbiCitadelA0_7.top`. I'm not quite comfortable enough yet with Nix to figure a solution, but my guess that some extra passthru config to insert `cv3/cv3plus` into the path after `fw/` for the wrapper script might be along the right lines.

I was able to try the latest driver anyway by switching to `ubuntu/latest` with:
```nix
rev = "f293e5036b343082d922695a4b7d264d4f27405c";
hash = "sha256-wkyX04mpGtHR6ZLDk7K8o4fb3qYVQ0PNNq1brclQECg=";
```

As for the S3 issue, upon waking the driver detects with `Citadel A0 Unassigned Chip Found....` in the `fprintd.service` journal instead of `Citadel A0 CID7 Chip Found....` which it will show on a fresh boot. This is probably an actual issue with the driver, and I think a fix would require a bug submission on the launchpad (and a very distant hope Broadcom would actually do anything if Canonical asked). As a workaround, I've modified the wrapper script to insert the proper CID number when it rewrites the path (after the second memcpy):

```c
// ... memcpy ...

char* unassigned_otp = strstr(rewritten, "Unassigned.otp");
if (unassigned_otp != NULL) strcpy(unassigned_otp, "7.otp");

// ... printf ...
```

Horribly jank, and I'm not sure if there are bad consequences if used on another device, but it works\* for me. The \*caveat being I need to login and wait a bit before the fingerprint works again. The fix for that seems to be a `usbreset` (part of `pkgs.usbutils`) coming out of S3 suspend:

```nix
systemd.services.fprintUsbReset = {
  wantedBy = [ "suspend.target" ];
  after = [ "suspend.target" ];
  serviceConfig.Type = "exec";
  script = "${pkgs.usbutils}/bin/usbreset '0a5c:5843'";
};
```
