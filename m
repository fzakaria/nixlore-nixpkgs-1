From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sun, 23 Feb 2025 02:48:20 +0000
Message-ID: <383282.rc1966654180@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966519227@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966519227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966654180
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -201,14 +328,32 @@ in
> [...]
>  
>        serviceConfig = {
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = ''${h2oExe} ${
> +          lib.escapeShellArgs (
> +            lib.optionals (cfg.mode != null) [
> +              "--mode"
> +              cfg.mode

I think I can agree
