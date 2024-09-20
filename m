From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Fri, 20 Sep 2024 09:01:56 +0000
Message-ID: <343001.rc1768252083@nixpkgs.nixlore.dev>
In-Reply-To: <343001.rc1768167677@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.rc1768167677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1768252083
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +      --replace-fail 'return errors.New("cant found Gnutls so load path")' 'gc.Gnutls = "${lib.getLib gnutls}/lib/libgnutls.so.30"' \
> +      --replace-fail '"errors"' ' '
> +
> +    substituteInPlace user/module/probe_bash.go \
> +      --replace-fail '/bin/bash' '/run/current-system/sw/bin/bash'
> +
> +    substituteInPlace user/config/config_bash.go \
> +      --replace-fail '/bin/bash' '/run/current-system/sw/bin/bash'

I try this but I found that the bash when building package is diffrent from the user environment. The bash which is got from here won't link to libreadline.so
