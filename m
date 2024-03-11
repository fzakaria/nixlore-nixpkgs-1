From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Mon, 11 Mar 2024 08:01:14 +0000
Message-ID: <292120.rc1519281699@nixpkgs.nixlore.dev>
In-Reply-To: <292120.rc1506374174@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev> <292120.rc1506374174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1519281699
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-bad
> +    gst-plugins-good
> +  ]);
> +
> +  meta = with lib; {

> Since nix.dev is NixOS-blessed documentation, their best pratices advices are authoritative

Nothing in the nix.dev link indicates that `meta = with lib;` is unacceptable - that's a separate case from `with lib;` at the top of a file.

I do not consider this worth blocking a review on.

> attributes not recognized by (say) stdenv.mkDerivation are treated as environment vars to the shell

Nit: basically [**_all_** attributes are treated as envvars](https://nixos.org/manual/nix/stable/language/derivations#optional).

> By using env you are explicitly saying this is an environment variable.

Agreed, the point of `env` is to be explicit about intention. If an attribute's purpose is to be used as an envvar and not a builder arg, then it should use `env`.
