From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 29 Jan 2025 16:17:41 +0000
Message-ID: <265771.rc1934187864@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1933758948@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1933758948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1934187864
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,195 @@
> [...]
> +    cmakeConfigurePhase
> +    pnpmConfigHook
> +  '';
> +
> +  buildPhase = ''
> +    ninjaBuildPhase
> +    cd /build/source
> +    tauriBuildHook

both `pre-` and `postBuild` are already called, twice each by `ninjaBuildPhase` and `tauriBuildHook`
(using multiple hooks like that is kinda hacky in nixpkgs right now)
