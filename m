From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dioxus-cli: new project uses wrong version of wasm-bindgen
Date: Sun, 15 Dec 2024 00:47:28 +0000
Message-ID: <365271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365271
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After creating a new project, `dx serve` tries to build project with wasm-bindgen 0.2.93, but project requires version 0.2.99.

(I don't know where this reference to 0.2.93 comes from; nixos 24.11 has version 0.2.95)

I tried installing different versions of wasm-bindgen by default, but `dx serve` always uses version 0.2.93.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Create new dx project:
  ```console
  [brian@miacis:~/tree/personal]$ dx new
  ✔ 🤷   Which sub-template should be expanded? · Web
  🤷   Project Name: phone_db
  ✔ 🤷   How do you want to create CSS? · Vanilla
  ✔ 🤷   Should the application use the Dioxus router? · true
  ```
2. Attempt build:
  ```console
  [brian@miacis:~/tree/personal/phone-db]$ dx serve
    👑 Build done.                                                                                                                  thread 'main' panicked at src/builder.rs:188:14:
  called `Result::unwrap()` on an `Err` value:
  
  it looks like the Rust project used to create this wasm file was linked against
  version of wasm-bindgen that uses a different bindgen format than this binary:
  
    rust wasm file schema version: 0.2.99
       this binary schema version: 0.2.93
  
  Currently the bindgen format is unstable enough that these two schema versions
  must exactly match. You can accomplish this by either updating this binary or
  the wasm-bindgen dependency in the Rust project.
  
  You should be able to update the wasm-bindgen dependency with:
  
      cargo update -p wasm-bindgen --precise 0.2.93
  
  don't forget to recompile your wasm file! Alternatively, you can update the
  binary with:
  
      cargo install -f wasm-bindgen-cli --version 0.2.99
  
  if this warning fails to go away though and you're not sure what to do feel free
  to open an issue at https://github.com/rustwasm/wasm-bindgen/issues!
  
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  2024-12-15T00:19:46.532517Z ERROR dioxus_cli::builder: Bindgen build failed: Any { .. }
  2024-12-15T00:19:47.991081Z ERROR dioxus_cli::builder: Failed to update wasm-bindgen: Output {
      status: ExitStatus(
          unix_wait_status(
              25856,
          ),
      ),
      stdout: "",
      stderr: "    Updating crates.io index\nerror: failed to select a version for the requirement `wasm-bindgen = \"=0.2.99\"`\ncandidate versions found which didn't match: 0.2.93\nlocation searched: crates.io index\nrequired by package `web-sys v0.3.76`\n    ... which satisfies dependency `web-sys = \"^0.3.61\"` (locked to 0.3.76) of package `dioxus-fullstack v0.5.6`\n    ... which satisfies dependency `dioxus-fullstack = \"^0.5.6\"` (locked to 0.5.6) of package `dioxus v0.5.6`\n    ... which satisfies dependency `dioxus = \"^0.5\"` (locked to 0.5.6) of package `phone-db v0.1.0 (/home/brian/tree/personal/phone-db)`\n",
  }
  Error: 🚫 Serving project failed:
  
  Caused by:
      Build Failed: WASM bindgen build failed!
      This is probably due to the Bindgen version, dioxus-cli is using `0.2.93` which is not compatible with your crate.
      Please reinstall the dioxus cli to fix this issue.
      You can reinstall the dioxus cli by running `cargo install dioxus-cli --force` and then rebuild your project
  (devenv)
  ```
4. So try to downgrade project to wasm-bind-get 0.2.93 also, but this fails, because project requires 0.2.99:
```console
[brian@miacis:~/tree/personal/phone-db]$  cargo update -p wasm-bindgen --precise 0.2.93
    Updating crates.io index
error: failed to select a version for the requirement `wasm-bindgen = "=0.2.99"`
candidate versions found which didn't match: 0.2.93
location searched: crates.io index
required by package `web-sys v0.3.76`
    ... which satisfies dependency `web-sys = "^0.3.61"` (locked to 0.3.76) of package `dioxus-fullstack v0.5.6`
    ... which satisfies dependency `dioxus-fullstack = "^0.5.6"` (locked to 0.5.6) of package `dioxus v0.5.6`
    ... which satisfies dependency `dioxus = "^0.5"` (locked to 0.5.6) of package `phone-db v0.1.0 (/home/brian/tree/personal/phone-db)`
```
## Expected behavior

Should be possible to get this to build.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241128.c71ad5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/bm4ga8rzxqcydd16i39admpjwc01x94a-source`

## Notify maintainers

@Rizary

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365271
