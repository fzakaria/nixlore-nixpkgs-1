From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: format via nixfmt; bump to 2.3
Date: Sat, 09 Nov 2024 14:52:18 +0000
Message-ID: <354534.rc1835420528@nixpkgs.nixlore.dev>
In-Reply-To: <354534.rc1835363399@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev> <354534.rc1835363399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534#discussion_r1835420528
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
> @@ -41,15 +65,17 @@ stdenv.mkDerivation rec {
> [...]
>        -pa $out/lib/wings-${version}/ebin -run wings_start start_halt "$@"
>      EOF
> +
>      chmod +x $out/bin/wings
> +    runHook postInstall
>    '';
>  
>    meta = {

I'd like to remind you that `with lib;`, although common, is now a discouraged practice. "It looks cleaner" and "I don't use a LSP so can't relate" are both indicators of personal preference and I do not feel the need to entertain either of those. Additionally, this is a PR to update, format and migrate a package. "Add `with lib;` here it's cleaner!" is fully unsubstantial, and in my opinion, fully out of place.

If you are willing to understand why I'm choosing not to add it, see the issue linked above and [this comment](https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242). Seeing we have nothing else to discuss, I will also not be interacting with you further.

Have a good day.
