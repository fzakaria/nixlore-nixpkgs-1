From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 06:55:27 +0000
Message-ID: <396168.rc2030058880@nixpkgs.nixlore.dev>
In-Reply-To: <396168.patch.7a54a8ecfb9e@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev> <396168.patch.7a54a8ecfb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#discussion_r2030058880
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -15,7 +16,7 @@
>    xorg,
>    libxkbcommon,
>    libdrm,
> -  withSELinux ? false,
> +  withSELinux ? config.selinuxSupport,

I was quite surprised to see that Celeste 64 has SELinux support, but after looking at its source tree, [I don't think it actually does](https://github.com/search?q=repo%3AEXOK%2FCeleste64%20selinux&type=code)? I imagine what could have happened is that this was copied this from another derivation without realizing that SELinux doesn't actually do anything without support on the application side.

Or, maybe .NET has support for it? Or maybe there's a setup hook I'm missing?
