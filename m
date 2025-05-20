From: "erahhal" <erahhal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Tue, 20 May 2025 18:42:09 +0000
Message-ID: <405651.c2895462323@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2895462323
X-GitHub-Login: erahhal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing packages break too though.  E.g. the following will break the build:

```
  hardware.sane = {
    enable = true;
    brscan5 = {
      enable = true;
      netDevices = {
        brother = {
          model = "MFC-L2710DW";
          nodename = "BRW8CC84B1E2FC1";
        };
      };
    };
  };
```

with:

```
┃        > /nix/store/h3k2hi4ra3y2hg4ydkgp0m2zm5dbi1l0-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'.
┃        > /nix/store/h3k2hi4ra3y2hg4ydkgp0m2zm5dbi1l0-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules: udev rules check failed.
```
