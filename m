From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 13:14:14 +0000
Message-ID: <278454.rc1476046192@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476033000@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476033000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476046192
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

Actually, the service logs everything into a file (hardcoded path in the code), so not in the journal.
I only set this env var in order to redirect logs into it.
