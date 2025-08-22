From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Fri, 22 Aug 2025 10:28:29 +0000
Message-ID: <421047.rc2293355445@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2288874714@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2288874714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2293355445
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7252,10 +7252,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };

> There is precedent for adding a new version/variant to an existing package. I can't remember who I spoke to at Nix Vegas about this, but someone knowledgeable who said it was "ok". I also have personally had similar PRs merged.

This might have been the case up until a while ago, but with the introduction of "required status checks", I don't think it is OK to merge these anymore. Especially with the announcement in #424273, it would be good to tell the CI team about this case, when you're merging with failing checks (aka with the checkbox explicitly checked).

They might not break the base branch, but they break CI in PRs like staging-next and haskell-updates - these run taking these changes into account.

Do we really need the `callPackage` here at all? Can't we just do `gradle_9-unwrapped = gradle-packages.gradle_9;` (and for all others, too)?
