From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Sat, 05 Oct 2024 21:02:30 +0000
Message-ID: <344225.rc1788713492@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1779906820@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1779906820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1788713492
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    keywords = [
> +      "Database"
> +      "SQL"
> +    ];
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

After a bit more research, now I understand why including the desktopEntry as an argument to `mkDerivation` is actually useful for overrides. It is, however, unfortunate that LSP features are not helpful when using finalAttrs.
