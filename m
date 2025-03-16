From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fprintd: add elanmoc2 support
Date: Sun, 16 Mar 2025 05:45:37 +0000
Message-ID: <363609.c2727209654@nixpkgs.nixlore.dev>
In-Reply-To: <363609@nixpkgs.nixlore.dev>
References: <363609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363609#issuecomment-2727209654
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depau/libfprint:elanmoc2 is currently in an unbuildable state due to recent libfprint updates (1.94.7 -> 1.94.9), You either need to update the elanmoc2 branch, or revert fprintd to the latest commit that was compatible with 1.94.7 libfprint.

While I like the idea of this being built into NixOS, either the upstream maintainer or nixpkgs would need to keep the out of tree driver in sync with fprintd requirements. Neither of which seem super likely due to the state of things. There is also the issue that the elanmoc2 setting would be exclusive and limit compatibility to devices only supported by that driver. Since fingerprint readers are often singular and builtin, not a huge issue or any kind of roadblocker. 

Ideally this entire branch should just be merged upstream but I dont feel confidant enough in the code to endorse something like that atm. From personal experience, the driver tends to be very hit or miss in regards to reading the fingerprint. Seems to be power/sleep related but ive not been able to confirm anything in regards to that. 

Here is my current overlay file in `/etc/nixos/configuration.nix` for anyone wanting to experiment at home

```
nixpkgs.overlays = [
  (final: prev:
{
  libfprint = prev.libfprint.overrideAttrs (old: {
    src = builtins.fetchGit {
      url = "https://gitlab.freedesktop.org/depau/libfprint.git";
      ref = "elanmoc2";
      # rev = "f4439ce96b2938fea8d4f42223d7faea05bd4048";
    };
  });

  fprintd = prev.fprintd.overrideAttrs (old: {
    mesonCheckFlags = [
      # PAM related checks are timing out
      "--no-suite" "fprintd:TestPamFprintd" 
      # Tests 
      #       FPrintdManagerPreStartTests.test_manager_get_no_default_device 
      #       FPrintdManagerPreStartTests.test_manager_get_no_devices 
      # are failing
      "--no-suite" "fprintd:FPrintdManagerPreStartTests"
    ];
  });
})
];
```
