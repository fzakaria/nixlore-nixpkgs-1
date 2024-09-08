From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Sun, 08 Sep 2024 18:17:06 +0000
Message-ID: <339705.rc1749316425@nixpkgs.nixlore.dev>
In-Reply-To: <339705.rc1749297331@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev> <339705.rc1749297331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#discussion_r1749316425
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -1,25 +1,28 @@
> [...]
> +  libsoup_3,
>    makeBinaryWrapper,
>    makeWrapper,
> +  mesa,
> +  mpv-unwrapped,
> +  stdenv,
>    undmg,
> +  webkitgtk_4_1,

The ordering should be restored, everything except `mpv-unwrapped` is removed from `mkLibraryPath`, and `LIBGL_ALWAYS_SOFTWARE` removed. I am on wayland and it still built and ran with this modifications.
