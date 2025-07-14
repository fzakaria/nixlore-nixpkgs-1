From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: use pyproject = true, use --replace-fail
Date: Mon, 14 Jul 2025 11:34:46 +0000
Message-ID: <424913.rc2204678118@nixpkgs.nixlore.dev>
In-Reply-To: <424913.rc2203525204@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev> <424913.rc2203525204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913#discussion_r2204678118
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -85,6 +85,8 @@ python3.pkgs.buildPythonApplication rec {
>      else
>        null;
>  
> +  build-system = [ python3.pkgs.setuptools ];

It does build, but it's not using the right version of the package for cross builds, so things are liable to break in future:

```
nix-repl> pkgsCross.aarch64-multiplatform.meson.nativeBuildInputs                                   
[
  «derivation /nix/store/larsjhyzxl4vbkz6g621ka2d0z9krqcg-python3-3.13.4.drv»
  «derivation /nix/store/n0p3hjx9hdavhzgdsb9m7p46cg0yxc45-wrap-python-hook.drv»
  «derivation /nix/store/a2dp2pis7mapql336wjf75kalv2z7nra-ensure-newer-sources-hook.drv»
  «derivation /nix/store/fwpxjqrg1gslb7cl3l84zqhl7fky9a97-python-remove-tests-dir-hook.drv»
  «derivation /nix/store/z0g5vza9c42n6qb1vpdjmwgjpxyqirfm-python-remove-bin-bytecode-hook.drv»
  «derivation /nix/store/h2a3w00qmlyhq5hn7snqfjcha82g62lq-pypa-build-hook.sh.drv»
  «derivation /nix/store/0bcg5qi6nxh6nw2n6p5mbvb9rhxwr7yp-python-runtime-deps-check-hook.sh.drv»
  «derivation /nix/store/9x9bsdk8g70s8hb1dcv3gdbhdgky6ahw-pypa-install-hook.drv»
  «derivation /nix/store/34cmg6gcd7r6ag65z1wm04b6i497q6qm-python-namespaces-hook.sh.drv»
  «derivation /nix/store/qwgacn1g3qbmlzmpv6px78szbqg6bxk4-python-output-dist-hook.drv»
  «derivation /nix/store/1gz8wg40dbp0srz0f9ljj5vymlv20jwm-install-shell-files.drv»
  «derivation /nix/store/x3v559gl0l8jxlai5a501cizg1dzfpqk-python3.13-setuptools-80.7.1-aarch64-unknown-linux-gnu.drv»
]
```

Note how, in this x86_64 → aarch64 cross evaluation, the aarch64 version of setuptools is used even though it's a build dependency.
