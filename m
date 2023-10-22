From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Meson: refactor
Date: Sun, 22 Oct 2023 01:41:17 +0000
Message-ID: <262368.rc1367820933@nixpkgs.nixlore.dev>
In-Reply-To: <262368.patch.742b981304f8@nixpkgs.nixlore.dev>
References: <262368@nixpkgs.nixlore.dev> <262368.patch.742b981304f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262368#discussion_r1367820933
X-GitHub-Login: SuperSandro2000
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

don't think this makes a difference but whatever
