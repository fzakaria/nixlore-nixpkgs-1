From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Thu, 18 Jul 2024 20:13:38 +0000
Message-ID: <301030.rc1683425452@nixpkgs.nixlore.dev>
In-Reply-To: <301030.rc1683321703@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.rc1683321703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1683425452
X-GitHub-Login: adrlau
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

Is it rigth to have to install -Dm 777  for autopatchelf to work?    the run hook worked with 555, but now i need write privilege as well. And i can no longer run the binary.  


result/bin/mricron: result/bin/mricron: no version information available (required by result/bin/mricron)
result/bin/mricron: result/bin/mricron: no version information available (required by result/bin/mricron)
result/bin/mricron: result/bin/mricron: no version information available (required by result/bin/mricron)
result/bin/mricron: symbol lookup error: result/bin/mricron: undefined symbol:
