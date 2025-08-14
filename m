From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Thu, 14 Aug 2025 18:45:39 +0000
Message-ID: <421047.rc2277460991@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2267070738@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2267070738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2277460991
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7252,10 +7252,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };
>    gradle-unwrapped = gradle_8-unwrapped;

I suggest that the default version of Gradle be bumped in a separate PR.

There are several reasons for this:

* Gradle 9 is very new and many Gradle plugins will need to be updated for it.
* The choice of which Gradle to use would probably best be left to the individual package maintainers or the version of Gradle should be set to match the upstream packages (very few of which will be on Gradle 9)
* It would be nice to make Gradle 9 available sooner rather than later, so that people can begin using it for new packages (and upgrading existing packages) or for use-cases that are not part of Nixpkgs.
