From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] janet: 1.31 -> 1.32.1
Date: Tue, 17 Oct 2023 16:28:10 +0000
Message-ID: <261147.rc1362422021@nixpkgs.nixlore.dev>
In-Reply-To: <261147.patch.39c060e64a49@nixpkgs.nixlore.dev>
References: <261147@nixpkgs.nixlore.dev> <261147.patch.39c060e64a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261147#discussion_r1362422021
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -1,19 +1,30 @@
> [...]
>  
>    postPatch = ''
>      substituteInPlace janet.1 \
>        --replace /usr/local/ $out/
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    # error: Socket is not connected
> +    substituteInPlace meson.build \
> +      --replace "'test/suite-ev.janet'," ""

Converted the patch to this
