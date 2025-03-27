From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: init at 1.53.0
Date: Thu, 27 Mar 2025 17:44:24 +0000
Message-ID: <393744.rc2017286540@nixpkgs.nixlore.dev>
In-Reply-To: <393744.rc2016764884@nixpkgs.nixlore.dev>
References: <393744@nixpkgs.nixlore.dev> <393744.rc2016764884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2017286540
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakectl/package.nix b/pkgs/by-name/la/lakectl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/lakectl";
> +  versionCheckProgramArg = "--version";
> +
> +  # Set HOME to a temporary directory during install check or else the checkHook fails
> +  installCheckPhase = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +

Ok, this will do I guess.
The issue with `versionCheckHook` was not the format of the output (it would have been happy with `lakectl version: 1.2.3`). The problem is that the program crashes if `$HOME` is not writable, which is the case in the limited environment in which the hook runs.
