From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vym: update
Date: Sat, 13 Jan 2024 22:39:51 +0000
Message-ID: <277540.rc1451616184@nixpkgs.nixlore.dev>
In-Reply-To: <277540.rc1451603830@nixpkgs.nixlore.dev>
References: <277540@nixpkgs.nixlore.dev> <277540.rc1451603830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277540#discussion_r1451616184
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
> @@ -61,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
>        drawn by hand or any drawing software vym offers much more features to
>        work with such maps.
>      '';
> -    license = licenses.gpl2Plus;
> -    maintainers = [ maintainers.AndersonTorres ];
> -    platforms = platforms.linux;
> +    license = with lib.licenses; [ gpl2Plus ];

My arguments (in the sense of "I agree with this", not in the sense of "I wrote this") against `with` are summarized here: https://nix.dev/guides/best-practices.html#with-scopes

Because of it I prefer to reduce the abuses of `with`, especially the `with` inside `with`.
A healthy compromise to me is restrict `with` to single-line statements.
