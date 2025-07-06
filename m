From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icann-rdap: init at 0.0.22
Date: Sun, 06 Jul 2025 09:39:09 +0000
Message-ID: <422729.rc2188132299@nixpkgs.nixlore.dev>
In-Reply-To: <422729.patch.788284bef556@nixpkgs.nixlore.dev>
References: <422729@nixpkgs.nixlore.dev> <422729.patch.788284bef556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422729#discussion_r2188132299
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  cargoHash = "sha256-2R6GrcuksEOk8GiVkFhMljS12V2n0J1rCw9MCOtwMjA=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  env.OPENSSL_NO_VENDOR = true;
> +
> +  # https://github.com/icann/icann-rdap/issues/138

preCheck = ''
  export XDG_CACHE_HOME=$(mktemp -d)
  export XDG_CONFIG_HOME=$(mktemp -d)
'';
