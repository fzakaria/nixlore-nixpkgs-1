From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ddcci-driver
Date: Wed, 20 Mar 2024 10:10:56 +0000
Message-ID: <297312.c2009193890@nixpkgs.nixlore.dev>
In-Reply-To: <297312@nixpkgs.nixlore.dev>
References: <297312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297312#issuecomment-2009193890
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/15/diffs
This should do. Build works. Still have to try the result.
@Krutonium, you can try the fix with this and tell me if it works, if you want:
```nix
  boot.extraModulePackages = with config.boot.kernelPackages; [
    (
      ddcci-driver.overrideAttrs (old: {
        patches = [
          (pkgs.fetchpatch {
            url = "https://gitlab.com/Sweenu/ddcci-driver-linux/-/commit/7f851f5fb8fbcd7b3a93aaedff90b27124e17a7e.patch";
            hash = "sha256-Y1ktYaJTd9DtT/mwDqtjt/YasW9cVm0wI43wsQhl7Bg=";
          })
        ];
      })
    )
  ];
```
