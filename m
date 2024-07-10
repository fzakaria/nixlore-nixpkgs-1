From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Wed, 10 Jul 2024 00:10:31 +0000
Message-ID: <323161.rc1671379969@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665311077@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665311077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1671379969
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -353,6 +353,7 @@ rec {
>  
>    wasi32 = {
>      config = "wasm32-unknown-wasi";
> +    rustc.config = "wasm32-wasi";

Must have missed that it hit master... Anyway, rebased on master and updated. Thank you.

(Somewhat annoyingly, `installShellCompletion` stopped failing silently, so some things stopped building (e.g. charasay and qrtool. e.g. rq and galerio still work.). I guess this is unrelated, [expected](https://github.com/NixOS/nixpkgs/pull/289517#pullrequestreview-2092500881), a problem for cross compilation in general, and should be fixed separately.)
