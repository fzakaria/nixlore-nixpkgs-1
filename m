From: "MikaelElkiaer" <MikaelElkiaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Tue, 03 Dec 2024 07:22:37 +0000
Message-ID: <358533.c2513741624@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2513741624
X-GitHub-Login: MikaelElkiaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a comment here: https://github.com/NixOS/nixpkgs/commit/65589eea8994dc9d8ea2b03d7161990b53adf402#commitcomment-149808683, but I guess this is a better place for it.

I have been searching far and wide, but I am still unsure how to properly handle this change.
Using home-manager, I just want to uninstall my 6.0 SDK and only install 8.0 and 9.0 - i. e.:

```diff
     (
       with pkgs.dotnetCorePackages;
       combinePackages [
         sdk_9_0
         sdk_8_0_3xx
-        sdk_6_0_1xx
       ]
     )
```

But I am met with `error: Package ‘dotnet-core-combined’ in /nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/pkgs/development/compilers/dotnet/build-dotnet.nix:212 is marked as insecure, refusing to evaluate.`.
So far I've had to either:

1. Add to my home-manager config:
    ```nix
    nixpkgs.config.permittedInsecurePackages = [
      "dotnet-core-combined"
      "dotnet-sdk-6.0.428"
      "dotnet-sdk-7.0.410"
      "dotnet-sdk-wrapped-6.0.428"
    ];
    ```
2. Run commands with `NIXPKGS_ALLOW_INSECURE=1` and `--impure`

Anything to help me out or point me in the right direction?
