From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sat, 20 Jan 2024 00:08:22 +0000
Message-ID: <282148.rc1460035455@nixpkgs.nixlore.dev>
In-Reply-To: <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev> <282148.patch.efa2193ff08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#discussion_r1460035455
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -1,89 +1,62 @@
> [...]
> -    install -D -m 755 out_linux/Release/mozc_emacs_helper   $out/lib/mozc/mozc_emacs_helper
> +  preConfigure = ''
> +    cd src
> +  '';
>  
> -    runHook postInstall
> +  buildAttrs.installPhase = ''
> +    unzip bazel-bin/unix/mozc.zip -x "tmp/*" -d /

we should run preInstall and postInstall hooks
