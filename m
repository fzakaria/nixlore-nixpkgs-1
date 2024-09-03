From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Tue, 03 Sep 2024 18:36:38 +0000
Message-ID: <339303.rc1742506079@nixpkgs.nixlore.dev>
In-Reply-To: <339303.rc1742456992@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev> <339303.rc1742456992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#discussion_r1742506079
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1329,7 +1329,9 @@ with pkgs;
>  
>    replaceDependency = callPackage ../build-support/replace-dependency.nix { };
>  
> -  replaceVars = callPackage ../build-support/replace-vars { };
> +  replaceVars = callPackage ../build-support/replace-vars { } // {
> +    withoutCheck = callPackage ../build-support/replace-vars { doCheck = false; };
> +  };

> people don’t expect to find more functions under a function

One of the reasons I tilted this (odd) way was that I was able to document this variant "under" `replaceVars` so that it appeared in context on https://noogle.dev/f/pkgs/replaceVars. That documentation outweighs the oddity of people finding or failing to find functions under a function... I think. 😁
