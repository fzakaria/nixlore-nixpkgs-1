From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: 1.2.1 -> 2.0.0
Date: Fri, 06 Jun 2025 12:42:12 +0000
Message-ID: <413618.rc2132126387@nixpkgs.nixlore.dev>
In-Reply-To: <413618.rc2131755140@nixpkgs.nixlore.dev>
References: <413618@nixpkgs.nixlore.dev> <413618.rc2131755140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413618#discussion_r2132126387
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -1,33 +1,44 @@
> [...]
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    detox
> +  ];
>    buildInputs = [ cups ];
>  
> +  unpackPhase = "tar -xf ${finalAttrs.src}/LabelPrinter-${finalAttrs.version}.001.tar.gz";

Thanks I forgot to use `nixpkgs-hammer`.
