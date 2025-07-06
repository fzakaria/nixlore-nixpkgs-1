From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icann-rdap: init at 0.0.22
Date: Sun, 06 Jul 2025 13:22:57 +0000
Message-ID: <422729.rc2188273788@nixpkgs.nixlore.dev>
In-Reply-To: <422729.rc2188132299@nixpkgs.nixlore.dev>
References: <422729@nixpkgs.nixlore.dev> <422729.rc2188132299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422729#discussion_r2188273788
X-GitHub-Login: paumr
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

Those environment variables are set correctly in the test-suite, thus, setting this in the `preCheck` should not make any difference.

The issue is that the rust crate ignores mentioned variables on MacOS, and uses `$HOME` instead. 
Which seems like a leaky abstraction, since running the tests should probably not rewrite the tool's cache/configuration.


If we still want to run the checks on darwin, this should probably work:
https://github.com/paumr/nixpkgs/commit/4daf661e9842efbe8fffae5add05736b4c9f8d64

Sadly I do not have a Mac in my build cluster, thus I can not verify if this works with sandboxing enabled.
