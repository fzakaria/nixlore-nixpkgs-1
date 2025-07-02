From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zulu: add version check in passthru.tests
Date: Wed, 02 Jul 2025 16:48:42 +0000
Message-ID: <421637.rc2180535677@nixpkgs.nixlore.dev>
In-Reply-To: <421637.patch.93cc932ee66d@nixpkgs.nixlore.dev>
References: <421637@nixpkgs.nixlore.dev> <421637.patch.93cc932ee66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421637#discussion_r2180535677
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
> @@ -141,6 +141,18 @@ let
>          fi
>        '';
>  
> +    doInstallCheck = true;
> +    installCheckPhase = ''
> +      echo "Checking 'java -version' output contains ${dist.jdkVersion}, 'OpenJDK', and 'Zulu'"
> +      output=`$out/bin/java -version 2>&1`
> +      # Our Zulu 23 package is a special case (and should be deleted as it is End-of-Life)

Is there a PR for that or shall we make one?
