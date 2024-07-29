From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vscode-runner: init at 1.6.1
Date: Mon, 29 Jul 2024 21:00:33 +0000
Message-ID: <330659.rc1695934146@nixpkgs.nixlore.dev>
In-Reply-To: <330659.rc1694320464@nixpkgs.nixlore.dev>
References: <330659@nixpkgs.nixlore.dev> <330659.rc1694320464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330659#discussion_r1695934146
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-runner/package.nix b/pkgs/by-name/vs/vscode-runner/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  dartEntryPoints = {
> +    "bin/vscode_runner" = "bin/vscode_runner.dart";
> +  };
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/vscode_runner \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ sqlite ]}

it seems that it is not needed anymore, it should be legacy from first tests
