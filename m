From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Fri, 08 Nov 2024 16:16:14 +0000
Message-ID: <354311.rc1834654158@nixpkgs.nixlore.dev>
In-Reply-To: <354311.rc1834484020@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.rc1834484020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1834654158
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so
> +    ln -s -T $out/lib/${libso} $out/lib/libfprint-2.so.2
> +
> +    # generate pkg-config file
> +    mkdir $out/lib/pkgconfig
> +    cat <<EOF >$out/lib/pkgconfig/libfprint-2.pc
> +    ${pcText}
> +    EOF

Hm, that's annoying. I think I'd make it templated and then use substituteAll inside the drv. You could even put the pkg-config file into a separate file in that case.
