From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Tue, 25 Mar 2025 10:44:50 +0000
Message-ID: <372170.rc2011818701@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.af04a80c7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2011818701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix
> @@ -0,0 +1,229 @@
> [...]
> +    };
> +
> +    # TODO assertions
> +
> +    process = {
> +      executable = pkgs.writeScriptBin "run-ghostunnel" ''
> +        #!${pkgs.runtimeShell}
> +        exec ${lib.getExe cfg.package} ${

not all service managers provide a direct way to set `PATH` per service like `systemd` does

this could also cover environment variables too - which i mention because i have seen a few service managers which support a single environment file which leaves end users without a way to set environment variables if distro upstream uses this file
