From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_46_=E2=86=92_47?=
Date: Thu, 26 Sep 2024 17:08:18 +0000
Message-ID: <333911.rc1777463411@nixpkgs.nixlore.dev>
In-Reply-To: <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev> <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911#discussion_r1777463411
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1527,6 +1527,8 @@ mapAliases ({
>    transmission-qt = lib.warn (transmission3Warning {suffix = "-qt";}) transmission_3-qt; # Added 2024-06-10
>    treefmt = treefmt2; # 2024-06-28
>    libtransmission = lib.warn (transmission3Warning {prefix = "lib";}) libtransmission_3; # Added 2024-06-10
> +  tracker = tinysparql; # Added 2024-09-05
> +  tracker-miners = localsearch; # Added 2024-09-05

Shouldn't this use `lib.warn`?

```suggestion
  tracker = lib.warn "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-05
  tracker-miners = lib.warn "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-05
```
