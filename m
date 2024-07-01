From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 16:29:04 +0000
Message-ID: <323696.rc1661293599@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1660602764@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1660602764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1661293599
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liana/default.nix b/pkgs/by-name/li/liana/default.nix
> @@ -61,27 +63,29 @@ rustPlatform.buildRustPackage rec {
> [...]
>        desktopName = "Liana";
>        comment = meta.description;
>      })
> -  ];
> +  ] else null;
>  
> -  doCheck = true;
> +  doCheck = if withGui then true else false;

yes, if I revert this back to `doCheck = true;` and do `nix-build -A lianad`:

```
failures:

---- config::tests::config_directory stdout ----
thread 'config::tests::config_directory' panicked at src/config.rs:482:13:
assertion failed: filepath.as_path().starts_with("/home/")
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    config::tests::config_directory

test result: FAILED. 50 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.07s

error: test failed, to rerun pass `--lib`
error: builder for '/nix/store/78if09d6hy9sr6ymcw6m1c6xzdh0si4z-lianad-5.0.drv' failed with exit code 101;
       last 10 log lines:
       > assertion failed: filepath.as_path().starts_with("/home/")
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     config::tests::config_directory
       >
       > test result: FAILED. 50 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.07s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run 'nix log /nix/store/78if09d6hy9sr6ymcw6m1c6xzdh0si4z-lianad-5.0.drv'.

```
