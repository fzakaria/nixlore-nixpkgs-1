From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: lowercase symbolic link
Date: Sat, 14 Sep 2024 01:57:13 +0000
Message-ID: <341694.rc1759640570@nixpkgs.nixlore.dev>
In-Reply-To: <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
References: <341694@nixpkgs.nixlore.dev> <341694.patch.074fd2032c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341694#discussion_r1759640570
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -67,7 +67,7 @@ in stdenv.mkDerivation rec {
>      printf '{"version":"%b"}' $version > $out/bin/resources/app/package.json
>      # Cypress now looks for binary_state.json in bin
>      echo '{"verified": true}' > $out/binary_state.json
> -    ln -s $out/opt/cypress/Cypress $out/bin/Cypress
> +    ln -s $out/opt/cypress/Cypress $out/bin/cypress

Make a wrapper which warns to tell the user to use the lowercase executable, with a comment that says `exit with 1 after 25.05`

Long deprecation necessary because this has been in a nixpkgs release instead of only unstable

Can be done with makeWrapper and `--run` https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F--run.%2Becho%2F&type=code
