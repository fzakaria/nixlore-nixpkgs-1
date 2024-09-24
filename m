From: "frenetic00" <frenetic00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libedgetpu: init at 0-unstable-2024-03-14
Date: Tue, 24 Sep 2024 13:13:37 +0000
Message-ID: <343786.rc1773321777@nixpkgs.nixlore.dev>
In-Reply-To: <343786.rc1772981102@nixpkgs.nixlore.dev>
References: <343786@nixpkgs.nixlore.dev> <343786.rc1772981102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343786#discussion_r1773321777
X-GitHub-Login: frenetic00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libedgetpu/package.nix b/pkgs/by-name/li/libedgetpu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp out/direct/k8/libedgetpu.so.1.0 $out/lib
> +    ln -s $out/lib/libedgetpu.so.1.0 $out/lib/libedgetpu.so.1
> +    mkdir -p $out/lib/udev/rules.d
> +    cp debian/edgetpu-accelerator.rules $out/lib/udev/rules.d/99-edgetpu-accelerator.rules
> +  '';

@Aleksanaa Thanks for your suggestions.

There aren't any pkg-config files from what I can see.

Regarding the headers, I've checked how the library is packaged for Debian and I've added a line in `installPhase` to install the relevant header files for the library.
