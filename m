From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Sat, 09 Nov 2024 06:28:02 +0000
Message-ID: <354253.rc1835289058@nixpkgs.nixlore.dev>
In-Reply-To: <354253.rc1835288923@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.rc1835288923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1835289058
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +    mkdir -p $out/opt/marktext $out/bin
> +
> +    cp -r build/*-unpacked/{locales,resources{,.pak}} $out/opt/marktext
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/marktext \
> +      --add-flags $out/opt/marktext/resources/app.asar \
> +      --add-flags ${lib.escapeShellArg commandLineArgs} \

@linsui I'm doing the same thing as other electron app. Please let me know if we are removing it tree-widly.
 https://github.com/NixOS/nixpkgs/blob/019690580c201adec4af78d79a7e6ad565a6c9e1/pkgs/applications/editors/vscode/vscode.nix#L15
