From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-cmdrun: unstable-2023-01-10 -> 0.6.0-unstable-2024-04-15
Date: Tue, 16 Apr 2024 13:26:14 +0000
Message-ID: <304312.rc1567360359@nixpkgs.nixlore.dev>
In-Reply-To: <304312.rc1567058993@nixpkgs.nixlore.dev>
References: <304312@nixpkgs.nixlore.dev> <304312.rc1567058993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304312#discussion_r1567360359
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-cmdrun/default.nix b/pkgs/tools/text/mdbook-cmdrun/default.nix
> @@ -1,21 +1,31 @@
> [...]
> -  # Tests are outdated currently, application works fine
> -  # See for more info: https://github.com/FauconFan/mdbook-cmdrun/issues/2
> -  doCheck = false;
> +  nativeBuildInputs = [
> +    mdbook # used by tests/book.rs
> +    nodePackages.nodejs # used by tests/regression/inline_call/input.md
> +    python3 # used by tests/regression/py_*
> +    util-linux # used by tests/regression/shell/input.md

I was not aware of this variable but that does sounds like the better one to use. I'll fix this now.
