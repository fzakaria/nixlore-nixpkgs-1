From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsad: init at 22.10.0
Date: Tue, 23 Jul 2024 11:34:37 +0000
Message-ID: <319034.rc1687898782@nixpkgs.nixlore.dev>
In-Reply-To: <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
References: <319034@nixpkgs.nixlore.dev> <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319034#discussion_r1687898782
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsad/package.nix b/pkgs/by-name/gs/gsad/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +    owner = "greenbone";
> +    repo = "gsa";
> +    rev = "refs/tags/v23.1.1";
> +    hash = "sha256-yA+B6fh8C07tGEoy/+FPvcvx3D1OfPig0Eoqv2oJfsA=";
> +  };
> +
> +  # web server
> +  src2 = fetchFromGitHub {

The names are misleading.

- The package that uses the same package version should be `src`.

- Name the web app source as `webAppSource`. 
  - externalize `webApp`: to a `let ... in` (before `mkDerivation`), because this is not part of the derivation. I think this blocks overrides for this. Humm... Something is not right. You could make it a derivation and only import it then. Try to figure out a better way. The pattern you have used is weird. Try to localize (scope) the `webApp` code/parts to it.
