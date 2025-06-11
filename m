From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qr-backup: init at 1.1.4
Date: Wed, 11 Jun 2025 17:48:43 +0000
Message-ID: <392426.rc2140756476@nixpkgs.nixlore.dev>
In-Reply-To: <392426.rc2139277254@nixpkgs.nixlore.dev>
References: <392426@nixpkgs.nixlore.dev> <392426.rc2139277254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392426#discussion_r2140756476
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qr-backup/package.nix b/pkgs/by-name/qr/qr-backup/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      --replace-fail '"python3", sys.argv[0]' "'$out/bin/qr-backup'"
> +  '';
> +
> +  installPhase = ''
> +    install -D -m 755 qr-backup "$out/bin/qr-backup"
> +    mv docs/qr-backup.1{.man,} # remove .man suffix
> +    installManPage docs/qr-backup.1
> +  '';

Ahh, whoops
