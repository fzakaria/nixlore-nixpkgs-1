From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Wed, 29 Nov 2023 23:38:59 +0000
Message-ID: <268055.rc1409992971@nixpkgs.nixlore.dev>
In-Reply-To: <268055.patch.38fe5aa51199@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev> <268055.patch.38fe5aa51199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1409992971
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/when/package.nix b/pkgs/by-name/wh/when/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 when $out/bin/when
> +    pod2man $src/when when.1

This line should be in the `postBuild`.
