From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: 1.2.1 -> 2.0.0
Date: Fri, 06 Jun 2025 08:27:37 +0000
Message-ID: <413618.rc2131757326@nixpkgs.nixlore.dev>
In-Reply-To: <413618.patch.585e6f6de175@nixpkgs.nixlore.dev>
References: <413618@nixpkgs.nixlore.dev> <413618.patch.585e6f6de175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413618#discussion_r2131757326
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -1,33 +1,44 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    detox
> +  ];
>    buildInputs = [ cups ];
>  
> +  unpackPhase = "tar -xf ${finalAttrs.src}/LabelPrinter-${finalAttrs.version}.001.tar.gz";
> +  sourceRoot = "LabelPrinter-${finalAttrs.version}";

I think this should be:

```suggestion
  sourceRoot = "${finalAttrs.src.name}/LabelPrinter-${finalAttrs.version}";
```

To be verified.
