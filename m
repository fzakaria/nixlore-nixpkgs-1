From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 07 Apr 2024 11:04:03 +0000
Message-ID: <288841.rc1554943750@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1553821099@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1553821099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1554943750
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

That wouldn't make it any better for overriding: you can only mark one attribute set as overridable, and they don't propagate.
The way it is now, we can override anything.
If I move back to how it was previously, we'll only be able to override the non-generic inputs, which is not useful.

Though, I'll gladly do it your way if you can show me how it can be done.
