From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Tue, 06 Aug 2024 22:52:36 +0000
Message-ID: <318614.rc1706191919@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.9876c2fe9e90@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.9876c2fe9e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706191919
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -96,6 +96,62 @@ let
> [...]
> +          stringWithSep="$(concatStringsSep ";" string)"
> +          [[ "$stringWithSep" == "lorem;ipsum;dolor;sit;amet" ]] || (echo "'\$stringWithSep' was not 'lorem;ipsum;dolor;sit;amet'" && false)
> +
> +          array=("lorem ipsum" "dolor" "sit amet")
> +          arrayWithSep="$(concatStringsSep ";" array)"
> +          [[ "$arrayWithSep" == "lorem ipsum;dolor;sit amet" ]] || (echo "'\$arrayWithSep' was not 'lorem ipsum;dolor;sit amet'" && false)
> +
> +          touch $out

Please add a test for `&` separator since Bash has a special treatment for this character for replacement strings in `${var//pattern/replacement}` that this function currently uses. See https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html

>If the patsub_replacement shell option is enabled using shopt, any unquoted instances of ‘&’ in string are replaced with the matching portion of pattern. This is intended to duplicate a common sed idiom.

https://www.gnu.org/software/bash/manual/html_node/The-Shopt-Builtin.html

>patsub_replacement
If set, Bash expands occurrences of ‘&’ in the replacement string of pattern substitution to the text matched by the pattern, as described above (see Shell Parameter Expansion). This option is enabled by default.
