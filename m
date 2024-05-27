From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 27 May 2024 22:41:45 +0000
Message-ID: <313497.rc1616420024@nixpkgs.nixlore.dev>
In-Reply-To: <313497.rc1616397093@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.rc1616397093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1616420024
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix
> @@ -0,0 +1,134 @@
> [...]
> +    in
> +      if lib.isAttrs config
> +      then lib.concatStringsSep "\n" (lib.collect lib.isString (mapAttrsRecursive' renderShort config))
> +      else renderShort [] config;
> +
> +in
> +  if !lib.hasAttrByPath path' nixos.config
> +  then throw "Couldn't resolve config path '${lib.showOption path'}'"

hmm, at first I just returned strings in case of errors, but then figured we probably want nonzero exit codes and so opted to `throw` instead

Maybe it'd be an idea to still `throw` but format the errors from `nixos-option` itself with a specific prefix that we can look for in stderr in the wrapper script, and if present cut off the stacktrace and only show the error message (plus perhaps also improve the message a bit)

I like sticking to throwing in the .nix script since it makes it less strictly coupled to being used with the wrapper script

Good point re `--help`--we could handle that and show the manpage in the wrapper script easily enough. The manpage & release notes should be updated but I wanted feedback on the functionality first ^^
