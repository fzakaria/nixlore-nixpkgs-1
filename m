From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 07 Apr 2024 13:01:12 +0000
Message-ID: <288841.rc1554964122@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1553821099@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1553821099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1554964122
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19100,6 +19100,9 @@ with pkgs;
>  
>    inotify-tools = callPackage ../development/tools/misc/inotify-tools { };
>  
> +  inherit (callPackages ../applications/misc/inochi2d { })

The original `callPackages` way didn't allow overriding properly. The one-file version with `callPackages` did allow overriding everything, but was a bit long. The current version allows overriding the most important stuff, while putting the generic stuff into a different file. This is how ffmpeg does it I believe.
I'll put some more thought into it and try to settle for something.
