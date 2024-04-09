From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sublime syntax converter
Date: Tue, 09 Apr 2024 18:58:04 +0000
Message-ID: <286401.rc1558149083@nixpkgs.nixlore.dev>
In-Reply-To: <286401.r1989943453@nixpkgs.nixlore.dev>
References: <286401@nixpkgs.nixlore.dev> <286401.r1989943453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286401#discussion_r1558149083
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0
> +  '';
> +
> +  meta = with lib; {
> +    description = "A C library for Etebase";
> +    homepage = "https://www.etebase.com/";
> +    license = licenses.bsd3;
> +    broken = stdenv.isDarwin;

Is this only broken on darwin or on all platforms except x86_64-linux or aarch64-linux? Note that we have more platforms than `{x86_64,aarch64}-{linux,darwin}`: https://github.com/NixOS/nixpkgs/blob/master/lib/systems/platforms.nix.

If it's broken for more, please use `platforms = `
