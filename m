From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Fri, 23 May 2025 15:36:59 +0000
Message-ID: <401680.rc2104851718@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2063301271@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2063301271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2104851718
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -119,31 +119,7 @@ let
> [...]
> -            throw "escapeSystemdExecArg only allows strings, paths, numbers and derivations";
> -      in
> -      replaceStrings [ "%" "$" ] [ "%%" "$$" ] (toJSON s);
> -
> -    # Quotes a list of arguments into a single string for use in a Exec*
> -    # line.
> -    escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
> +    inherit (config.systemd.package.functions) escapeSystemdExecArg escapeSystemdExecArgs;

This here is not wrong though?
