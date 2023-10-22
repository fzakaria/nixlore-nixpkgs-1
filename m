From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Meson: refactor
Date: Sun, 22 Oct 2023 23:34:15 +0000
Message-ID: <262368.rc1367990859@nixpkgs.nixlore.dev>
In-Reply-To: <262368.rc1367820933@nixpkgs.nixlore.dev>
References: <262368@nixpkgs.nixlore.dev> <262368.rc1367820933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262368#discussion_r1367990859
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -52,16 +64,18 @@ mesonCheckPhase() {
>  mesonInstallPhase() {
>      runHook preInstall
>  
> -    # shellcheck disable=SC2086
> -    local flagsArray=($mesonInstallFlags "${mesonInstallFlagsArray[@]}")
> +    local flagsArray=()
> +
> +    flagsArray+=($mesonInstallFlags "${mesonInstallFlagsArray[@]}")

Future-proof.

The `$meson...` vars should be added last, and when in the future they change it can be done easier.
