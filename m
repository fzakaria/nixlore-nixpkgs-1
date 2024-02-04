From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests.nixpkgs-check-by-name: Syntactic `callPackage` detection and allow new package variants
Date: Sun, 04 Feb 2024 23:06:53 +0000
Message-ID: <285089.rc1477473474@nixpkgs.nixlore.dev>
In-Reply-To: <285089.rc1477106471@nixpkgs.nixlore.dev>
References: <285089@nixpkgs.nixlore.dev> <285089.rc1477106471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477473474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.rs b/pkgs/test/nixpkgs-check-by-name/src/eval.rs
> @@ -280,9 +335,10 @@ pub fn check_values(
>                      })
>                  }
>              };
> -            check_result.map(|value| (attribute_name.clone(), value))
> -        },
> -    ));
> +            Ok::<_, anyhow::Error>(check_result.map(|value| (attribute_name.clone(), value)))

Oh actually no this problem came back after I removed the only explicit `anyhow::bail` (which converted the `NixFileResult::Err` into an `anyhow::Result`, see https://github.com/NixOS/nixpkgs/pull/285089#discussion_r1477470990):
```
error[E0283]: type annotations needed
   --> src/eval.rs:332:13
    |
332 |             Ok(check_result.map(|value| (attribute_name.clone(), value)))
    |             ^^ cannot infer type of the type parameter `E` declared on the enum `Result`
333 |         })
334 |         .collect_vec()?,
    |                       - type must be known at this point
    |
    = note: multiple `impl`s satisfying `anyhow::Error: From<_>` found in the following crates: `anyhow`, `core`:
            - impl<E> From<E> for anyhow::Error
              where E: StdError, E: Send, E: Sync, E: 'static;
            - impl<T> From<!> for T;
            - impl<T> From<T> for T;
    = note: required for `std::result::Result<Validation<Nixpkgs>, anyhow::Error>` to implement `FromResidual<std::result::Result<Infallible, _>>`
help: consider specifying the generic arguments
    |
332 |             Ok::<Validation<(std::string::String, Package)>, E>(check_result.map(|value| (attribute_name.clone(), value)))
    |               +++++++++++++++++++++++++++++++++++++++++++++++++

```
I'll keep the fish for now :laughing:

I guess it's because of how `anyhow::Result` only conforms to `StdError` for specific error types, and it doesn't have an explicit error type without `anyhow::bail`.
