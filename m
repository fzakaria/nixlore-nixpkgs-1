From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 17:37:27 +0000
Message-ID: <380005.rc1946915569@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946915569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -20,6 +21,15 @@ let
>  
>    inherit (lib.strings) toJSON;
>  
> +  # define this binding in the top-level let-block so that it only prints once
> +  warnSystemEquals = lib.warn (lib.concatStringsSep " " [
> +    "It seems that you're comparing platform attrsets using plain == equality,"
> +    "which is not supported, and will result in an error soon."
> +    "Use `--abort-on-warn` to find the location of this warning."

```suggestion
    "Use `--abort-on-warn --show-trace` to find the location of this warning."
```
