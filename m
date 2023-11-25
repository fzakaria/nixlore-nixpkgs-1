From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:17:49 +0000
Message-ID: <269551.rc1404815155@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404813561@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404813561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404815155
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,76 @@
> [...]
> +    '';
> +  };
> +
> +  config = mkIf config.environment.stub-ld {
> +    systemd.tmpfiles.rules = [
> +      (rule-for pkgs)
> +    ] ++ optionals (pkgs.stdenv.system == "x86_64-linux") [
> +      (rule-for pkgs.pkgsi686Linux)

No, I use the `pkgsStatic.runCommandCC` from the argument given, so it should match that arch. Maybe I should rename the variable so that's clearer? Shadowing well known variable names can definitely be counted as a footgun.
