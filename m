From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.jdk8: mark broken for musl
Date: Fri, 12 Jul 2024 15:34:15 +0000
Message-ID: <281621.rc1676112837@nixpkgs.nixlore.dev>
In-Reply-To: <281621.rc1675958672@nixpkgs.nixlore.dev>
References: <281621@nixpkgs.nixlore.dev> <281621.rc1675958672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281621#discussion_r1676112837
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -215,6 +215,10 @@ let
>        maintainers = with maintainers; [ edwtjo ];
>        platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
>        mainProgram = "java";
> +      # Broken for musl at 2024-01-17. Tracking issue:
> +      # https://github.com/NixOS/nixpkgs/issues/281618
> +      # error: ‘isnanf’ was not declared in this scope
> +      broken = stdenv.hostPlatform.isMusl;

I confirm it is still broken.

![image](https://github.com/user-attachments/assets/82a29065-6d93-4229-aa26-2d1f9901c9c7)

There are patches at Alpine but this is a rabbithole. I tried it a couple of times. For now, i think it's better to mark it broken. Since I don't have the time for it and this is a confirmed problem.
