From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 07:48:47 +0000
Message-ID: <404233.rc2447089926@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2447089926
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,219 @@ rec {
> [...]
> +        sep = if isLong optionName then "=" else "";
> +        inherit explicitBool formatArg;
> +      };
> +    in
> +    lib.cli.toCommandLine optionFormat;
> +
> +  /**
> +    Similar to `toCommandLine`, with the exception that this returns a string of shell-escaped arguments instead of a list.

Same as i pointed out for `toCommandLineShellGNU`
Describe what the function does. Refer to the underlying things later.
