From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 03 Feb 2024 08:32:10 +0000
Message-ID: <278454.rc1477017845@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476033000@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476033000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1477017845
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

That unfortunately doesn't work,  `nixosTests.mealie` returns "/dev/stdout not found".
Is there some kind of protection for `/dev/` in systemd services ?
Because with `StandardOutput="journal"` that would be the ideal setup for log rotation

EDIT: Found that the logger in mealie was outputing in file AND stdout, so I just removed the log file, and let the stdout redirection to journal
