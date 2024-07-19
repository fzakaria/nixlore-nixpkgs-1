From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Fri, 19 Jul 2024 04:20:01 +0000
Message-ID: <301030.rc1683761552@nixpkgs.nixlore.dev>
In-Reply-To: <301030.rc1683321703@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.rc1683321703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1683761552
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

you can completely remove the line `runHook autoPatchelfHook $out/bin/${pname}` The hook gets called automatically and since `mricron` is the only binary in `bin` it is the only one which gets patched
