From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Fri, 20 Oct 2023 20:01:20 +0000
Message-ID: <261798.rc1367441131@nixpkgs.nixlore.dev>
In-Reply-To: <261798.patch.36eff4f43199@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.patch.36eff4f43199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1367441131
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -38,6 +38,11 @@ mesonConfigurePhase() {
>      runHook postConfigure
>  }
>  
> +if [ -z "${dontUseMesonConfigure-}" -a -z "${configurePhase-}" ]; then

Avoid stylistical reformatting
