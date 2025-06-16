From: "lukasngl" <lukasngl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Mon, 16 Jun 2025 10:12:00 +0000
Message-ID: <416733.rc2149575321@nixpkgs.nixlore.dev>
In-Reply-To: <416733.rc2149412612@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.rc2149412612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2149575321
X-GitHub-Login: lukasngl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  buildInputs = [ systemd.dev ];
> +
> +  configureFlags = [ "--with-systemd=${systemd.dev}" ];
> +
> +  passthru.tests.smokeTest = runCommand "php-systemd-smoke-test" { } ''
> +    # php will exit with a non-zero exit code, if the extension is not loaded

okay, wanted to add the comment, since its not 100% clear that the "echo ok" is executed only if it "works"
