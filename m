From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooklaserver: init at 2.11.1.2
Date: Thu, 04 Jul 2024 00:20:16 +0000
Message-ID: <324410.rc1664931215@nixpkgs.nixlore.dev>
In-Reply-To: <324410.rc1664907950@nixpkgs.nixlore.dev>
References: <324410@nixpkgs.nixlore.dev> <324410.rc1664907950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324410#discussion_r1664931215
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  filenameMapping = {
> +    "x86_64-linux" = "OoklaServer-linux-x86_64-static-musl.zip";
> +    # Mach-O universal binary with 2 architectures: [x86_64:Mach-O 64-bit executable x86_64] [arm64]
> +    "x86_64-darwin" = "OoklaServer-macosx.zip";
> +    "aarch64-darwin" = "OoklaServer-macosx.zip";
> +    "aarch64-linux" = "OoklaServer-linux-aarch64-static-musl.zip";
> +    "i686-windows" = "OoklaServer-windows32.zip";
> +    "x86_64-windows" = "OoklaServer-windows64.zip";

I saw some code refer to `stdenv.isWindows` but it seems that does not exists. Any suggestion on alternative?
