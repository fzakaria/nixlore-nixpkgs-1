From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 03 Feb 2024 09:48:10 +0000
Message-ID: <278454.rc1477032954@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476033000@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476033000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1477032954
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,89 @@
> [...]
> +      wantedBy = [
> +        "multi-user.target"
> +      ];
> +
> +      environment = {
> +        PYTHONPATH = pkg.python.pkgs.makePythonPath ([ pkg ] ++ pkg.propagatedBuildInputs);
> +        PRODUCTION = "true";
> +        MEALIE_LOG_FILE = "/var/log/mealie/mealie.log";

However, as I removed `LOGGER_FILE` entirely, I also had to remove some admin features that was fetching logs from the file.

For now, let's keep the "dirty" removal of all of it, as stated in https://github.com/mealie-recipes/mealie/pull/3102#discussion_r1476531794, the logging will be refactored soon, so I'll adapt it to the final form then
