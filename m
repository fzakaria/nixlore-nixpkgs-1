From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sat, 21 Feb 2026 09:04:45 +0000
Message-ID: <376299.rc2836002664@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2754501190@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2754501190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2836002664
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +                runHook postInstall
> +            '';
> +
> +          dontConfigure = args'.dontConfigure or true;
> +          dontFixup = args'.dontFixup or true;
> +
> +          inherit outputHash outputHashAlgo;

I have a feeling this is 1. overcomplicating this pr, and 2. there is no explanation that how it could be implemented without complicating things.
