From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 23 Jun 2025 11:34:59 +0000
Message-ID: <392710.rc2161402288@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2157934542@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2157934542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2161402288
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -76,4 +76,9 @@ in
>      cargoHash = "sha256-pnMxWWfvr1/AEp8DvG4awig8zjdHizJHoZ5RJA8CL08=";
>    };
>  
> +  cargo-pgrx_0_14_1 = generic {

Should have waited a bit to post the previous comment :sweat_smile:
I tried using cargo-pgrx 0.14.3, but it fails with this error:

```
Error:
   0: The installed cargo-pgrx 0.14.3 is not compatible with the dependencies in ./Cargo.toml:
      pgrx = 0.14.1, pgrx-macros = 0.14.1, pgrx-sql-entity-graph = 0.14.1
      cargo-pgrx and pgrx library versions must be identical.
      help: cargo install cargo-pgrx --version 0.14.1 --locked

Location:
   src/metadata.rs:83
```

https://github.com/pgcentralfoundation/pgrx/blob/c0de15d29d2ef175f3b56b630f85af09448094e5/cargo-pgrx/src/metadata.rs#L83

Seems like the version of cargo-pgrx must be the same minor, but the patch can be lower (which is not the case here, it's the other way around).
