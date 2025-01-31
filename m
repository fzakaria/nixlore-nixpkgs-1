From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-compute-runtime-legacy1: Fix typos and documentation
Date: Fri, 31 Jan 2025 17:32:54 +0000
Message-ID: <378076.rc1937653215@nixpkgs.nixlore.dev>
In-Reply-To: <378076.patch.974cc14298f1@nixpkgs.nixlore.dev>
References: <378076@nixpkgs.nixlore.dev> <378076.patch.974cc14298f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378076#discussion_r1937653215
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -234,6 +234,9 @@
>  - The `intel` driver for the X server (`services.xserver.videoDrives = [ "intel" ]`) is no longer functional due to incompatibilities with the latest Mesa version.
>    All users are strongly encouraged to switch to the generic `modesetting` driver (the default one) whenever possible, for more information see the manual chapter on [Intel Graphics](#sec-x11--graphics-cards-intel) and issue [#342763](https://github.com/NixOS/nixpkgs/issues/342763).
>  
> +- The `intel-compute-runtime` package dropped support for older GPUs, and only supports 12th Gen and newer from now on.
> +    Intel GPUs from Gen 8,9 and 11 need to install the `intel-compute-runtime-legacy1` package.

If we can fit it here, instead of "install", let's say "add to `hardware.graphics.extraPackages`"? People often take "install" as "add to `environment.systemPackages`".
