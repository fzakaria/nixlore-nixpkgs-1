From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 3.2 -> 4.0
Date: Sun, 21 Apr 2024 02:57:44 +0000
Message-ID: <300595.rc1573552556@nixpkgs.nixlore.dev>
In-Reply-To: <300595.patch.16986ab608d6@nixpkgs.nixlore.dev>
References: <300595@nixpkgs.nixlore.dev> <300595.patch.16986ab608d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300595#discussion_r1573552556
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -97,18 +75,17 @@ in stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Interactive, extensible editor for binary data";
>      homepage = "http://www.jemarch.net/poke";
> -    changelog = "https://git.savannah.gnu.org/cgit/poke.git/plain/ChangeLog?h=releases/poke-${version}";
> +    changelog = "https://git.savannah.gnu.org/cgit/poke.git/plain/ChangeLog?h=releases/poke-${finalAttrs.version}";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres kira-bruneau ];
>      platforms = platforms.unix;

```suggestion
    maintainers = with lib.maintainers; [ AndersonTorres kira-bruneau ];
    platforms = lib.platforms.unix;
```
