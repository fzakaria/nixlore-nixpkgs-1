From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Fri, 09 May 2025 07:58:36 +0000
Message-ID: <405282.c2865548031@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2865548031
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, this works (somehow callPackage could not find nugetPackageHook):
```nix
      mkWrapper = callPackage "${nixpkgs}/pkgs/development/compilers/dotnet/wrapper.nix" {
        inherit (dotnetCorePackages)
          nugetPackageHook
          ;
      };
```

Should we expose mkWrapper?
