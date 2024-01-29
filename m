From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cook-cli: init at 0.7.1
Date: Mon, 29 Jan 2024 11:57:22 +0000
Message-ID: <280610.rc1469486190@nixpkgs.nixlore.dev>
In-Reply-To: <280610.rc1469169477@nixpkgs.nixlore.dev>
References: <280610@nixpkgs.nixlore.dev> <280610.rc1469169477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280610#discussion_r1469486190
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  postPatch = ''
> +    cp -r ${ui}/* "ui/public"
> +  '';
> +
> +  OPENSSL_NO_VENDOR = 1;
> +
> +  ui = buildNpmPackage {

oh cool! Didn't know about `passthru` and overrides. Makes sense.
