From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: init at 2.6.0
Date: Mon, 05 Feb 2024 08:50:33 +0000
Message-ID: <286446.rc1477841980@nixpkgs.nixlore.dev>
In-Reply-To: <286446.patch.59e1cf86b47b@nixpkgs.nixlore.dev>
References: <286446@nixpkgs.nixlore.dev> <286446.patch.59e1cf86b47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286446#discussion_r1477841980
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lx-music-desktop/default.nix b/pkgs/applications/audio/lx-music-desktop/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r opt $out/opt
> +    cp -r usr/share $out/share
> +
> +    substituteInPlace $out/share/applications/lx-music-desktop.desktop \
> +      --replace "/opt/lx-music-desktop/lx-music-desktop" "$out/bin/lx-music-desktop" \

replace-fail is recommended
