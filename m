From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Tue, 26 Mar 2024 09:49:20 +0000
Message-ID: <298048.rc1538904196@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1538170906@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1538170906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1538904196
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    platforms = [
> +      "i686-linux"
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +      "riscv-linux"
> +    ];

After an offline discussion with @blitz: We should use the intersection between platforms where Limine builds and where the userspace tools are useful. So I think

`platforms.linux` is correct. Possibly also `platforms.darwin`. Aye?
