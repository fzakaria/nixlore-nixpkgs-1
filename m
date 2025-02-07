From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 17:48:53 +0000
Message-ID: <380005.rc1946933793@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946933793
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

I guess for consistency:

```suggestion
  warnPlatformEquals = lib.warn (lib.concatStringsSep " " [
```
