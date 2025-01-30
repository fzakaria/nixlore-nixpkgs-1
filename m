From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diversion-cli: init at 0.7.195
Date: Thu, 30 Jan 2025 08:12:35 +0000
Message-ID: <372202.rc1935176187@nixpkgs.nixlore.dev>
In-Reply-To: <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
References: <372202@nixpkgs.nixlore.dev> <372202.patch.d7c516c65392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372202#discussion_r1935176187
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diversion-cli/package.nix b/pkgs/by-name/di/diversion-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    assert lib.assertMsg (builtins.hasAttr stdenv.hostPlatform.system srcs)
> +      "Diversion CLI is not available for ${stdenv.hostPlatform.system}";
> +    fetchurl {
> +      url = srcs.${stdenv.hostPlatform.system}.url;
> +      sha256 = srcs.${stdenv.hostPlatform.system}.sha256;
> +    };
> +
> +  phases = [ "installPhase" ];

```suggestion
  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;
```
Explicitly setting phases is not recommended.
