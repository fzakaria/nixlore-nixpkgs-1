From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 06 May 2025 13:29:18 +0000
Message-ID: <402815.rc2075483568@nixpkgs.nixlore.dev>
In-Reply-To: <402815.rc2066286443@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev> <402815.rc2066286443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#discussion_r2075483568
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -14,6 +15,8 @@
>    libv4l,
>    open-timeline-io,
>    frei0r,
> +  rnnoise-plugin,
> +  enablePlugins ? true,

In the absence of any actual user who wants to customize this more, and who isn't happy with one of the following
* using an override to set `enablePlugins = false`
* seperate `kdenlive`/`kdenliveWithPlugins`
* seperate `kdenliveMinimal` / `kdenlive` packages


I fully agree with this take: https://github.com/NixOS/nixpkgs/pull/402815#issuecomment-2853935530

I would not have the time to write let alone maintain a way to add plugins like that, especially since different plugins need to be added to different environment variables.

IMO there is such a thing a s too much configurabiliy, if nobody needs it, and it just creates a maintenance burden for no reason.
