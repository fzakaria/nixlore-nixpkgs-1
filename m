From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools: use version
Date: Fri, 29 Nov 2024 18:03:01 +0000
Message-ID: <359930.rc1863828185@nixpkgs.nixlore.dev>
In-Reply-To: <359930.patch.0e6cb950cfb7@nixpkgs.nixlore.dev>
References: <359930@nixpkgs.nixlore.dev> <359930.patch.0e6cb950cfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359930#discussion_r1863828185
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -26,7 +26,11 @@ rec {
>      ];
>    };
>  
> -  extract = args@{ name ? "${args.pname}-${args.version}", postExtract ? "", src, ... }: pkgs.runCommand "${name}-extracted" {
> +  extract = args@{ pname, version, name ? null, postExtract ? "", src, ... }:
> +  if name != null then
> +    throw "The 'name' argument is deprecated. Use 'pname' and 'version' instead to construct the name."
> +  else

golf: this is 

```
assert lib.assertMsg (name == null) "The `name` argument is deprecated. Use `pname` and `version` instead to construct the name.";
```
