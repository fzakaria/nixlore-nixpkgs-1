From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Fri, 23 Feb 2024 21:10:39 +0000
Message-ID: <287632.rc1501168461@nixpkgs.nixlore.dev>
In-Reply-To: <287632.rc1501149013@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev> <287632.rc1501149013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#discussion_r1501168461
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvectors/default.nix b/pkgs/servers/sql/postgresql/ext/pgvectors/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scalable Vector database plugin for Postgres, written in Rust, specifically designed for LLM";
> +    homepage = "https://github.com/tensorchord/pgvecto.rs";
> +    maintainers = with maintainers; [ esclear ];
> +    platforms = [ "x86_64-linux" ];

I think this would be wrong.
`platforms.linux` is currently
```
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ]
```
However, pgvecto.rs is currently only supported for amd64, i.e. x86_64, and arm.
I didn't have the opportunity to test with arm yet and don't know which architectures, specifically, are supported, so I put in `x86_64-linux` for now.
