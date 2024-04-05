From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Fri, 05 Apr 2024 13:11:59 +0000
Message-ID: <301260.rc1553610570@nixpkgs.nixlore.dev>
In-Reply-To: <301260.rc1553606918@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.rc1553606918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1553610570
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    lz4
> +    zstd
> +  ];
> +in
> +symlinkJoin {
> +  # The scripts we are exporting here will rarely change. So having them
> +  # versionized is not very important.
> +  inherit (linuxHeaders) src version;

Why wouldn't we want to communicate what kernel version the scripts are from?
