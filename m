From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brisk: init at 2.3.0
Date: Sun, 09 Feb 2025 07:30:45 +0000
Message-ID: <367627.rc1948027026@nixpkgs.nixlore.dev>
In-Reply-To: <367627.patch.ecc4b5cfe9b9@nixpkgs.nixlore.dev>
References: <367627@nixpkgs.nixlore.dev> <367627.patch.ecc4b5cfe9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367627#discussion_r1948027026
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brisk/package.nix b/pkgs/by-name/br/brisk/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    keybinder3
> +    libayatana-appindicator
> +  ];
> +
> +  passthru = {
> +    pubspecSource = runCommand "pubspec.lock.json" { buildInputs = [ yq ]; } ''
> +      yq . ${src}/pubspec.lock > $out
> +    '';

I like this idea. It might be worth adding to `buildDartApplication` directly.
