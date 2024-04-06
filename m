From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 06 Apr 2024 07:15:41 +0000
Message-ID: <288841.rc1554540328@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1553821099@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1553821099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1554540328
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19100,6 +19100,9 @@ with pkgs;
>  
>    inotify-tools = callPackage ../development/tools/misc/inotify-tools { };
>  
> +  inherit (callPackages ../applications/misc/inochi2d { })

> I believe `callPackages` is the correct thing to use, however I'm using `callPackage` internally (which I shouldn't), so it only allows me to override the things at the top of `default.nix`, which is not a lot. I'll see what I can do.

That's how callPackages is supposed to be used AFAICT.

I'm not sure I like the current iteration better tbh. Especially the manual passing of args is weird; that's what we have callPackage for. Take a look at emacs or ffmpeg if you want to see how that works.
