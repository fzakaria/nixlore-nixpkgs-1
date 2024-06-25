From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Tue, 25 Jun 2024 05:21:25 +0000
Message-ID: <321668.rc1652002335@nixpkgs.nixlore.dev>
In-Reply-To: <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev> <321668.patch.15582e9b5ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#discussion_r1652002335
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin
> +
> +    for app in smw smw-leveledit smw-worldedit; do
> +      chmod +x $out/games/$app
> +
> +      cat << EOF > $out/bin/$app
> +      #!/bin/sh

Why is there's a shebang here?
