From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: init at 1.53.0
Date: Thu, 27 Mar 2025 16:15:53 +0000
Message-ID: <393744.rc2017041048@nixpkgs.nixlore.dev>
In-Reply-To: <393744.rc2016764884@nixpkgs.nixlore.dev>
References: <393744@nixpkgs.nixlore.dev> <393744.rc2016764884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2017041048
X-GitHub-Login: daspk04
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

Thanks @GaetanLepage! 

I added a custom `versionCheck`. I tested it and it works fine. Let me know what you think.

I think if we have something like `versionCheckRegex = "lakectl version: ${version}";` supported for `versionCheckHook` then would be nice.
