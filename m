From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qidi-slicer-bin: init at 1.2.0
Date: Mon, 11 Nov 2024 20:31:41 +0000
Message-ID: <337224.rc1837160526@nixpkgs.nixlore.dev>
In-Reply-To: <337224.rc1836926559@nixpkgs.nixlore.dev>
References: <337224@nixpkgs.nixlore.dev> <337224.rc1836926559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337224#discussion_r1837160526
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  appimageTools,
> +  fetchurl,
> +  webkitgtk,

An input like `webkitgtk_4_1` doesn't work in my case, I get the error
```console
/nix/store/c0djl96jgj1xmkag8pwp0lb9c4pifwvn-qidi-slicer-1.1.5-extracted/usr/bin/bin/qidi-slicer: error while loading shared libraries: libwebkit2gtk-4.0.so.37: cannot open shared object file: No such file or directory
```
at runtime. The "plain" `webkitgtk` input has version `2.44.3+abi=4.0`, which works.

What is the procedure in this case?
