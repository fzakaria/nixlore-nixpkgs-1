From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Mon, 24 Jun 2024 19:44:56 +0000
Message-ID: <321668.rc1651535152@nixpkgs.nixlore.dev>
In-Reply-To: <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev> <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#discussion_r1651535152
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      #!/bin/sh
> +      $out/games/$app $out/share/games/smw
> +    EOF
> +      chmod +x $out/bin/$app
> +    done
> +  '';
> +
> +  meta = with lib; {

Please remove `with lib;` and use `lib.` explicitly where needed, like in `lib.licenses.gpl2Plus`.

And format the whole file with `nixfmt-rfc-style` while you are at it.
