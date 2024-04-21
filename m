From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poke: 3.2 -> 4.0
Date: Sun, 21 Apr 2024 02:57:20 +0000
Message-ID: <300595.rc1573552268@nixpkgs.nixlore.dev>
In-Reply-To: <300595.patch.16986ab608d6@nixpkgs.nixlore.dev>
References: <300595@nixpkgs.nixlore.dev> <300595.patch.16986ab608d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300595#discussion_r1573552268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -97,18 +75,17 @@ in stdenv.mkDerivation rec {
> [...]
>        new_version="$(curl -s https://www.jemarch.net/poke |
>            pcregrep -o1 '>poke ([0-9.]+)</a>')"
> -      update-source-version ${pname} "$new_version"
> +      update-source-version poke "$new_version"
>      '';
>    };
> 
>    meta = with lib; {

It deserves a removal (https://github.com/NixOS/nixpkgs/issues/208242)

```suggestion
  meta = {
```
