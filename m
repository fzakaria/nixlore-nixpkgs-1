From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket-bin: init at 8.16, maintainers: add dpk
Date: Tue, 04 Mar 2025 08:56:52 +0000
Message-ID: <386715.rc1978932185@nixpkgs.nixlore.dev>
In-Reply-To: <386715.rc1978120701@nixpkgs.nixlore.dev>
References: <386715@nixpkgs.nixlore.dev> <386715.rc1978120701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386715#discussion_r1978932185
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/bin.nix b/pkgs/development/interpreters/racket/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +    {
> +      aarch64-darwin = fetchurl {
> +        url = "https://download.racket-lang.org/releases/${version}/installers/racket-${version}-aarch64-macosx-cs.dmg";
> +        sha256 = "a15727e5eb8da18d81839c9f552e388217d49917a86298a83c9d280b249de8f7";
> +      };
> +      x86_64-darwin = fetchurl {
> +        url = "https://download.racket-lang.org/releases/${version}/installers/racket-${version}-x86_64-macosx-cs.dmg";
> +        sha256 = "4b7b3665cd1fae4845e3a7ff4e7f2c4fc9e5a2edf2d776a0dc58aa56e3469538";

According to someone I know who looked at your proposed changes, this won’t work as proposed because the hashes are in hex format. The reason these particular hashes are in hex format is because that makes it trivial to verify them by looking at the versions published [very prominently upstream](https://download.racket-lang.org/releases/8.16/). Note the existing Racket packages also have this kind of hash, presumably for the same reason.

That said, I probably won’t be back at my computer for the rest of the week so I can’t test and make the requested changes myself right now. This will have to wait.
