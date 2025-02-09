From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 10:37:57 +0000
Message-ID: <380265.rc1948059782@nixpkgs.nixlore.dev>
In-Reply-To: <380265.rc1948022742@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.rc1948022742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948059782
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -163,7 +182,19 @@ flutter319.buildFlutterApplication rec {
> [...]
> +  patches = [
> +    ./make-build-reproducible.patch
> +  ];
> +
> +  prepareBuildRunner = ''
> +    cp ${./build-runner.sh} build_runner
> +    substituteInPlace build_runner \
> +      --replace-fail "@bash@" "${lib.getExe bash}"

@RossComputerGuy Could you explain more clearly?
