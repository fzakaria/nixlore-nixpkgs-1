From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:30:07 +0000
Message-ID: <272380.rc1428664563@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.ac7944dab491@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.ac7944dab491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428664563
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1453,6 +1453,8 @@ with pkgs;
>  
>    makeHardcodeGsettingsPatch = callPackage ../build-support/make-hardcode-gsettings-patch { };
>  
> +  mitm-cache = callPackage ../build-support/mitm-cache { };

```suggestion
  mitm-cache = callPackage ../build-support/mitm-cache {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
