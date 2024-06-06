From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Thu, 06 Jun 2024 22:49:29 +0000
Message-ID: <317309.rc1630360648@nixpkgs.nixlore.dev>
In-Reply-To: <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1630360648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  patchPhase = ''
> +    pushd usr/lib/youtube-music-desktop-app
> +
> +    asar extract resources/app.asar patched-asar
> +
> +    # workaround for https://github.com/electron/electron/issues/31121
> +    sed -i "s#process\.resourcesPath#'$out/lib/resources'#g" \
> +      patched-asar/.webpack/main/index.js

We should use substituteInPlace --replace-fail to know when this fails
