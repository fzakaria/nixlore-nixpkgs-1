From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Meson: refactor
Date: Sun, 22 Oct 2023 01:41:53 +0000
Message-ID: <262368.rc1367821013@nixpkgs.nixlore.dev>
In-Reply-To: <262368.patch.742b981304f8@nixpkgs.nixlore.dev>
References: <262368@nixpkgs.nixlore.dev> <262368.patch.742b981304f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262368#discussion_r1367821013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -1,31 +1,43 @@
> [...]
> +        $mesonFlags
> +        "${mesonFlagsArray[@]}"
> +    )
> +
> +    echoCmd 'mesonConfigurePhase flags' "${flagsArray[@]}"
> +
> +    meson setup build "${flagsArray[@]}"
> +    cd build || { echoCmd 'mesonConfigurePhase' "could not cd to build"; exit 1; }

I think this cd change is important to have and it could break things but those would have been probably broken in some other way anyway
