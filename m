From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 19 Jul 2024 09:21:25 +0000
Message-ID: <327321.rc1684102940@nixpkgs.nixlore.dev>
In-Reply-To: <327321.rc1684075671@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.rc1684075671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1684102940
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,60 @@ stdenv.mkDerivation rec {
> [...]
> -    cp -v usb/55-Argyll.rules $out/etc/udev/rules.d/
> -
>      sed -i -e 's/^CREATED .*/CREATED "'"$(date -d @$SOURCE_DATE_EPOCH)"'"/g' $out/share/argyllcms/RefMediumGamut.gam
>  
> +    ${lib.optionalString stdenv.isLinux ''
> +      install -Dm444 udev-rules/55-Argyll.rules $out/etc/udev/rules.d/55-Argyll.rules
> +    ''}
>    '';

A few things:
1. it's now the 3rd round of review. I understand reviewers can miss details on the first round (I am guilty of this too), however both of our time is precious and I would wish to receive all feedback related to a change in the least number of batches possible (down to 1 if at all possible).
2. 80% of the feedback I received it's purely stylistic and not functionally changing the derivation in any way. `install -D` vs `mkdir + cp`, string concatenation instead of interpolation (and extra parentheses). A quick search reveals that `nixpkgs` contains all the patterns I used in other derivations and I don't see anywhere outlined which style is recommended / preferred / enforced.
3. Specifically for these cases of string interpolation, I prefer the derivations to have a easy way to change the order in which things happen, with the least amount of keystrokes possibles if you wish, so giving up on interpolation and going back to concatenation always means having to move around the plusses and the quotes. Especially on single line additions, particular care must be taken to ensure the final newline char is there, or use a multiline string delimited by `''`. It eventually turns out less readable for me.
