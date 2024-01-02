From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Tue, 02 Jan 2024 18:35:49 +0000
Message-ID: <277811.rc1439713436@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.9b6920dedf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1439713436
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    desktopName = "YourKit JavaProfiler";
> +    type = "Application";
> +    icon = "yourkit-java-profiler";
> +    terminal = false;
> +    categories = [ "Development" ];
> +    startupWMClass = "yourkit-java-profiler";
> +    startupNotify = false;
> +  };

I just noticed that when I run the application, it drops a `yourkit-yjp.desktop` into `~/.local/share/applications`, which I suspect will lead to a duplicate entry with this. So it may not in fact be a good idea to package a desktop file after all, sorry about that 😓
