From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsider: init at 0.1.0
Date: Wed, 11 Sep 2024 16:19:46 +0000
Message-ID: <341193.rc1755125754@nixpkgs.nixlore.dev>
In-Reply-To: <341193.patch.864ea663407b@nixpkgs.nixlore.dev>
References: <341193@nixpkgs.nixlore.dev> <341193.patch.864ea663407b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341193#discussion_r1755125754
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-lXYTZ3nvLrfEgo7AY/qSQYpXsyrdJuQQw43xREezNn0=";
> +
> +  # Tests need the executable in target/debug/
> +  preCheck = ''
> +    cargo build
> +  '';
> +
> +  meta = with lib; {

It's worth marking as broken on aarch64-darwin. When I try to build, it gives me an error:
```
nix run "github:samueltardieu/nixpkgs/binsider"#binsider
error: builder for '/nix/store/rs99446xa8a27cmciylkkydpjglni2xc-binsider-0.1.0.drv' failed with exit code 101;
       last 10 log lines:
       > error[E0599]: no variant or associated item named `PtraceSyscall` found for enum `WaitStatus` in the current scope
       >    --> /private/tmp/nix-build-binsider-0.1.0.drv-0/binsider-0.1.0-vendor.tar.gz/lurk-cli/src/lib.rs:222:29
       >     |
       > 222 |                 WaitStatus::PtraceSyscall(pid) => {
       >     |                             ^^^^^^^^^^^^^ variant or associated item not found in `WaitStatus`
       >
       > Some errors have detailed explanations: E0308, E0425, E0432, E0599.
       > For more information about an error, try `rustc --explain E0308`.
       > error: could not compile `lurk-cli` (lib) due to 25 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/rs99446xa8a27cmciylkkydpjglni2xc-binsider-0.1.0.drv'.
```
    
Something like:
```
       broken = stdenv.isDarwin && stdenv.isAarch64;
 ```
