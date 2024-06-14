From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Fri, 14 Jun 2024 17:22:22 +0000
Message-ID: <315205.rc1640141229@nixpkgs.nixlore.dev>
In-Reply-To: <315205.rc1636767800@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.rc1636767800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1640141229
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7584,7 +7584,7 @@ with pkgs;
>  
>    tracker = callPackage ../development/libraries/tracker { };
>  
> -  tracy = callPackage ../development/tools/tracy { };
> +  tracy-x11 = callPackage ../by-name/tr/tracy/package.nix { withWayland = false; };

I'm not saying your assessment is wrong, I'm merely proposing to have that being dealt with in a followup (or as an additional commit to this PR).

The PR fixes a crash at runtime, and already did a lot of rounds. The changes requested again might not be respectful to the PR author, who was merely sending a fix for a crash while being "very sleepy rn and don't really know what [...] doing".

We can always juggle things around a bit in unstable, especially editing release notes or removing "redundant packages".
