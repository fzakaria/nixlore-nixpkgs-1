From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Thu, 13 Jun 2024 14:06:33 +0000
Message-ID: <310617.rc1638284300@nixpkgs.nixlore.dev>
In-Reply-To: <310617.rc1637091159@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.rc1637091159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1638284300
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18118,9 +18118,11 @@ with pkgs;
>  
>    b4 = callPackage ../development/tools/b4 { };
>  
> -  babeltrace = callPackage ../development/tools/misc/babeltrace/v1.nix { };
> +  babeltracePackages = callPackage ../development/tools/misc/babeltrace { };

> This was recommended [here](https://github.com/NixOS/nixpkgs/pull/285681#issuecomment-1922860408). It think that using the recommended `babeltraceVersions` would be better than current `babeltracePackages` so I changed it.

I liked most this option:

> * Use something like `inherit (callPackages ...) babeltrace babeltrace 2`

I think there is no value in a `babeltracePackages` attribute set, when the attributes within this attribute set don't interact with each other, and there are just 2 of them. Also note it creates a bit more noise when you `nix search`.
