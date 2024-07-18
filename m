From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Thu, 18 Jul 2024 18:43:04 +0000
Message-ID: <301030.rc1683321703@nixpkgs.nixlore.dev>
In-Reply-To: <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1683321703
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    mkdir -p $out/share/${pname}
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +
> +    install -Dm555 ./MRIcron $out/bin/${pname}
> +    install -Dm444 -t $out/share/icons/hicolor/scalable/apps/ ./Resources/mricron.svg
> +    cp -r ./Resources/* $out/share/${pname}/
> +
> +    runHook autoPatchelfHook $out/bin/${pname}

wouldn't `autoPatchelf $out/bin/${pname}` do the trick? Also if you only want to patch `$out/bin/${pname}` you should add `dontAutoPatchelf = true;`
