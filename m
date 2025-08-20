From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Wed, 20 Aug 2025 17:17:40 +0000
Message-ID: <421047.rc2288822811@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2267070738@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2267070738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2288822811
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

There was a discussion of this in the "NixOS JVM" Matrix room, and the consensus seems to be that since Gradle 8 will continue to be maintained until Gradle 10 is released, that we should leave the default at Gradle 8 for now.

We can make a separate PR to make the default Gradle 9 and then work to upgrade broken packages.
