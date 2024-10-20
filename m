From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: fix shellcheck findings with enableStrictShellChecks enabled
Date: Sun, 20 Oct 2024 10:28:58 +0000
Message-ID: <349831.rc1807765344@nixpkgs.nixlore.dev>
In-Reply-To: <349831.patch.3b6564bc9087@nixpkgs.nixlore.dev>
References: <349831@nixpkgs.nixlore.dev> <349831.patch.3b6564bc9087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349831#discussion_r1807765344
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -384,14 +384,14 @@ in
> [...]
>            rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
>          '' + ''
> -            mkdir -m 0700 -p /var/cache/cups
> -            mkdir -m 0700 -p /var/spool/cups
> -            mkdir -m 0755 -p ${cfg.tempDir}
> +            mkdir -m 0700 /var/cache/cups || true
> +            mkdir -m 0700 /var/spool/cups || true
> +            mkdir -m 0755 ${cfg.tempDir} || true

This might fail for certain paths
