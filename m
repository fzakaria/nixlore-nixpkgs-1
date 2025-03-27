From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: init at 1.53.0
Date: Thu, 27 Mar 2025 14:30:29 +0000
Message-ID: <393744.rc2016810214@nixpkgs.nixlore.dev>
In-Reply-To: <393744.rc2016764884@nixpkgs.nixlore.dev>
References: <393744@nixpkgs.nixlore.dev> <393744.rc2016764884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2016810214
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

Thanks @GaetanLepage !

I removed this and added as suggested [here](https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2016763998).
I get error again as:
```
Executing versionCheckPhase
Did not find version 1.52.0 in the output of the command /nix/store/5k7lyhpz7lvl21darhdamqysiaq8jl61-lakectl-1.52.0/bin/lakectl --version
$HOME is not defined
Error executing command.
```

However if I keep the `installCheckPhase` then I don't get this error. I think the `versionCheckHook` expects the output to return only `1.52.0`, however the the `lakectl --version` command returns a string `lakectl version: 1.52.0`. 

Is  there any way to do a string pattern matching, like `lakectl version: ${version}`?
