From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Wed, 06 Mar 2024 05:45:49 +0000
Message-ID: <287632.rc1513851890@nixpkgs.nixlore.dev>
In-Reply-To: <287632.rc1513230449@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev> <287632.rc1513230449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#discussion_r1513851890
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scalable Vector database plugin for Postgres, written in Rust, specifically designed for LLM";
> +    homepage = "https://github.com/tensorchord/pgvecto.rs";
> +    maintainers = with maintainers; [ esclear ];
> +    platforms = [ "x86_64-linux" ];

For platforms, we usually list all the platforms that are not explicitly unsupported or cannot be supported for this package. For example, macOS-specific packages will only have `platforms.darwin`.  
A generic rust package however should theoretically compile on any platform where its dependencies can be compiled on.

The only platforms that are important to list here are the 4 platforms which Nixpkgs properly supports. If those are all supported in theory, just say `platforms.all` (default). If you know a package is specific for all UNIX platforms or only Linux from the get-go (i.e. util-linux), obviously mark it as such. Those are kinda rare though; even traditionally UNIX-only libraries such as GTK or Xorg theoretically function on Windows or macOS too these days.

If there is nothing preventing a build from working in theory but it doesn't compile or breaks at runtime for some reason, you mark it as broken as I suggested here.

Does pgvecto.rs have any explicit platform constraints? I was not able to find any in their documentation.
