From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: format via nixfmt; bump to 2.3
Date: Sat, 09 Nov 2024 14:38:38 +0000
Message-ID: <354534.rc1835415855@nixpkgs.nixlore.dev>
In-Reply-To: <354534.rc1835363399@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev> <354534.rc1835363399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534#discussion_r1835415855
X-GitHub-Login: Kek5chen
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

I don't use LSP, so I can't relate. It looks a lot cleaner with lib;-ing the meta tag. It's also used pretty widely this way. I don't see an issue with it apart from a cleaner definition.
