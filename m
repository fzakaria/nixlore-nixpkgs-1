From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Wed, 03 Jan 2024 15:40:10 +0000
Message-ID: <278498.rc1440597090@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1440597090
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/Konloch/bytecode-viewer/releases/download/v${finalAttrs.version}/Bytecode-Viewer-${finalAttrs.version}.jar";
> +    hash = "sha256-3F9maUCdfQu7pAxzWHWjmWDBd38RuxOhgZuxKReAjFw=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ jdk8 makeWrapper ];

`jdk8` is used at runtime, so putting it in `nativeBuildInputs` is wrong.

Since it's only used in a wrapper call, prolly fine to just remove it from `*Inputs` completely?

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
