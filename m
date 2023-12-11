From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.23 -> 0.2.24
Date: Mon, 11 Dec 2023 08:17:57 +0000
Message-ID: <270504.rc1422070995@nixpkgs.nixlore.dev>
In-Reply-To: <270504.rc1421676605@nixpkgs.nixlore.dev>
References: <270504@nixpkgs.nixlore.dev> <270504.rc1421676605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270504#discussion_r1422070995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
> @@ -39,17 +49,23 @@ let
> [...]
>      doCheck = false;
>  
>      # Enable tests via passthru to avoid cyclic dependency with equinox.
>      passthru.tests = {
> -      check = self.overridePythonAttrs { doCheck = true; };
> +      check = self.overridePythonAttrs {
> +        # We disable tests because they complain about the version of typeguard being too new.
> +        doCheck = true;

Yes, the problem is that the tests refuse to run because typeguard is too recent.
I could remove the whole `check = self.overridePythonAttrs {` block but I wanted to keep it for us to re-enable tests later.
Please, tell me if you prefer to simply get rid of it for now.
