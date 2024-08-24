From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Sat, 24 Aug 2024 10:41:29 +0000
Message-ID: <336638.rc1729933741@nixpkgs.nixlore.dev>
In-Reply-To: <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev> <336638.patch.b556d675aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#discussion_r1729933741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    mkdir -p $out
> +    cp -r opt $out
> +    cp -r usr/* $out
> +    rm $out/opt/wemeet/lib/libcurl.so
> +
> +    substituteInPlace $prefix/wemeetapp.sh \
> +      --replace "检测到窗口系统采用wayland协议，腾讯会议暂不兼容，程序即将退出！" \

Use --replace-fail
