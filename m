From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Sun, 09 Feb 2025 18:57:06 +0000
Message-ID: <380265.rc1948179155@nixpkgs.nixlore.dev>
In-Reply-To: <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev> <380265.patch.8a4fbb958246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#discussion_r1948179155
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -163,7 +182,19 @@ flutter319.buildFlutterApplication rec {
> [...]
> +    cp ${./build-runner.sh} build_runner
> +    substituteInPlace build_runner \
> +      --replace-fail "@bash@" "$SHELL"
> +    chmod +x build_runner
> +    export PATH=$PATH:$PWD
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

I don't think `nix-update-script` is enough in this case. It would update the source hash and the version, the cargo lockfile (not sure about cargo output hashes), but not the `pubspec.lock.json` or the flutter git hashes. Another flutter package that has an update script for reference: https://github.com/NixOS/nixpkgs/blob/a445e097777742116af7b70030b1b0e4f1618575/pkgs/by-name/en/ente-auth/update.sh
