From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.30_=E2=86=92_0.30.1;_{movim,nixos.movi?= =?utf-8?q?m}:_mysql_=E2=86=92_mariadb?=
Date: Mon, 28 Apr 2025 05:27:37 +0000
Message-ID: <401596.rc2062909746@nixpkgs.nixlore.dev>
In-Reply-To: <401596.rc2062729983@nixpkgs.nixlore.dev>
References: <401596@nixpkgs.nixlore.dev> <401596.rc2062729983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401596#discussion_r2062909746
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -475,10 +475,10 @@ in
>        database = {
>          type = mkOption {
>            type = types.enum [
> -            "mysql"
> +            "mariadb"

You will get an enum error saying you need to choose between `mariadb` or `posgresql` which is obvious enough in my opinion if you didn’t choose the default/recommended option of `posgresql`. Given there are maybe 3 users of this NixOS module, I didn’t think it was useful to add another assert in the code. Do you think it is worth it to add more lines to maintain about a property probably no one is using in practice?
