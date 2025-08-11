From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Mon, 11 Aug 2025 22:01:13 +0000
Message-ID: <417985.rc2268113259@nixpkgs.nixlore.dev>
In-Reply-To: <417985.rc2156782110@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.rc2156782110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2268113259
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/{bin,opt,share}
> +
> +    cp -r opt/Foxglove $out/opt/
> +    cp -r usr/share/icons $out/share/
> +    cp -r usr/share/mime $out/share/
> +
> +    ln -s "$out/opt/Foxglove/foxglove-studio" $out/bin/foxglove-studio

Is this an electron based application? If so try using the nixpkgs provided version of electron.
