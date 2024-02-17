From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 17 Feb 2024 17:50:03 +0000
Message-ID: <288841.rc1493377461@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1493370852@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1493370852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1493377461
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inochi2d/default.nix b/pkgs/applications/misc/inochi2d/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +      install -Dm755 out/cimgui.so -t $out/lib
> +    '';
> +
> +    preFixup = ''
> +      patchelf $out/bin/inochi-session --add-needed $out/lib/cimgui.so
> +    '';
> +
> +    dontStrip = true; # symbol lookup error: undefined symbol: , version

This doesn't work, as I have said previously. Removing `dontStrip` and adding `--add-rpath` caused it to segfault immediately, without an error message. `LD_DEBUG=all` barely showed anything being loaded and `ldd` doesn't even recognize it as an executable.
