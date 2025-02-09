From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 06:57:49 +0000
Message-ID: <380265.rc1948022742@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948022742
X-GitHub-Login: RossComputerGuy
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

This is not how it should be done, you should get the runtime shell from the stdenv
