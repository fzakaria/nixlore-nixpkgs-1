From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Sun, 22 Sep 2024 07:51:24 +0000
Message-ID: <343001.rc1770060035@nixpkgs.nixlore.dev>
In-Reply-To: <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1770060035
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    runHook preHook
> +
> +    substituteInPlace user/config/config_gnutls_linux.go \
> +      --replace-fail 'return errors.New("cant found Gnutls so load path")' 'gc.Gnutls = "${lib.getLib gnutls}/lib/libgnutls.so.30"' \
> +      --replace-fail '"errors"' ' '
> +
> +    substituteInPlace user/module/probe_bash.go \
> +      --replace-fail '/bin/bash' '/run/current-system/sw/bin/bash'

this is nixos specific, non nixos systems will not have `/run/current-system`

I suggest replace with `${bashInteractive}/bin/bash`
