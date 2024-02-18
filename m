From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 18 Feb 2024 09:12:55 +0000
Message-ID: <288841.rc1493697464@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1493370852@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1493370852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1493697464
X-GitHub-Login: Atemu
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

Hm that's annoying. I'd really rather not disable stripping. I'll experiment around perhaps.
