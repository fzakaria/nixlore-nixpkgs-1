From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 15 Jan 2024 18:00:50 +0000
Message-ID: <281192.rc1452645683@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.306032197810@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.306032197810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1452645683
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/0001-read-clang-flags-from-environment.diff b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/0001-read-clang-flags-from-environment.diff
> @@ -0,0 +1,17 @@
> [...]
> + fn main() {
> +     println!("cargo:rerun-if-changed=src/c.h");
> +     println!("cargo:rerun-if-changed=src/c.c");
> ++    println!("cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS");
> +     cc::Build::new()
> +         .compiler("clang-16")
> +         .file("./src/c.c")
> ++        .try_flags_from_environment("BINDGEN_EXTRA_CLANG_ARGS")

I'm using this env variable since that's what the `rustPlatform.bindgenHook` sets. If it's preferable, I can make a custom env variable.
