From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Thu, 07 Dec 2023 13:38:07 +0000
Message-ID: <272092.rc1418978624@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1418023744@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1418023744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1418978624
X-GitHub-Login: UARTman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkclipblock/default.nix b/pkgs/tools/misc/gtkclipblock/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "gtkclipblock";
> +  version = "0.2.2";
> +
> +  src = source;
> +
> +  nativeBuildInputs = [ meson cmake ninja pkg-config ];
> +
> +  buildInputs = [ gtk2 gtk3 gtk4 ];

It is *technically* optional, but removing it would complicate things significantly. Gtkclipblock's build file is set up in a way that allows either compiling the library for GTK 2,3 and 4 together or for each separately. So compiling it for 3 and 4 but not 2 would probably require patching the build file.
