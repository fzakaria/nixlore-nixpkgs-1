From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Mon, 28 Apr 2025 09:39:41 +0000
Message-ID: <401680.rc2063301271@nixpkgs.nixlore.dev>
In-Reply-To: <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2063301271
X-GitHub-Login: flokli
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

Not sure we absolutely need this:

I'm not confident escaping will change (at all), and especially not by someone setting `config.systemd.package` explicitly. We can probably just pull this from `pkgs.systemd`.
