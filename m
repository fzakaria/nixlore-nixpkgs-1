From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars.withoutCheck: init
Date: Wed, 04 Sep 2024 13:13:35 +0000
Message-ID: <339303.rc1743770784@nixpkgs.nixlore.dev>
In-Reply-To: <339303.rc1742456992@nixpkgs.nixlore.dev>
References: <339303@nixpkgs.nixlore.dev> <339303.rc1742456992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339303#discussion_r1743770784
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

All right, I'll do `replaceVarsWith`.
