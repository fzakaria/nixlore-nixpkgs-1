From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Mon, 05 May 2025 18:14:07 +0000
Message-ID: <404187.rc2073939241@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.651995563844@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.651995563844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r2073939241
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
> @@ -1,39 +1,55 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/Suwayomi/Suwayomi-Server/releases/download/v${finalAttrs.version}/Suwayomi-Server-v${finalAttrs.version}-r${toString finalAttrs.revision}.jar";
> -    hash = "sha256-mPzREuH89RGhZLK+5aIPuq1gmNGc9MGG0wh4ZV5dLTg=";
> +  src = fetchFromGitHub {
> +    owner = "Suwayomi";
> +    repo = "Suwayomi-Server";
> +    rev = "22df7e307427953ef5016cf3d24cfde9903d0101";

You can write the actual version here instead of the commit hash
