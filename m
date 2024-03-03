From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: fix systemd service (closes #291608)
Date: Sun, 03 Mar 2024 14:57:10 +0000
Message-ID: <291642.rc1510293072@nixpkgs.nixlore.dev>
In-Reply-To: <291642.patch.baf6a41e9f56@nixpkgs.nixlore.dev>
References: <291642@nixpkgs.nixlore.dev> <291642.patch.baf6a41e9f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291642#discussion_r1510293072
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
> @@ -40,13 +40,18 @@ buildGoModule {
> [...]
>  
>      substituteInPlace $out/share/applications/onedriver.desktop \
>        --replace "/usr/bin/onedriver-launcher" "$out/bin/onedriver-launcher" \
>        --replace "/usr/share/icons" "$out/share/icons"
> +
> +    substituteInPlace $out/lib/systemd/user/onedriver@.service \
> +      --replace "/usr/bin/onedriver" "$out/bin/onedriver" \
> +      --replace "/usr/bin/fusermount" "${fuse}/bin/fusermount"

I don't have an account to test this, but I am afraid this is incorrect: fusermount must be setuid to work, and only /run/wrappers/bin/fusermount is, not ${fuse}/bin/fusermount. So I expect this to fail.
