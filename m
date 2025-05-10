From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: missing standard library documentation
Date: Sat, 10 May 2025 21:49:27 +0000
Message-ID: <405914.c2869169628@nixpkgs.nixlore.dev>
In-Reply-To: <405914@nixpkgs.nixlore.dev>
References: <405914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405914#issuecomment-2869169628
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it, sorry for the trouble!

Edit: The std docs are definitely _built_, but I haven't yet figured out why they do not find their way into the output when the patch is enabled. Still digging.

Edit 2: My current suspicion is that the docs are installed once for each target, and each docs installation removes the previous target's docs from the output. BPF being the last target to perform this uninstall + install procedure, the `rustc.doc` output is left with no alloc or std docs (as the BPF targets contain neither).

From the logs:

```
rustc> Dist rust-docs-1.86.0-aarch64-apple-darwin
rustc> 	finished in 5.713 seconds
rustc> Installing stage2 docs (aarch64-apple-darwin)
rustc> install: creating uninstall script at /nix/store/b7zqhjyx4zzcv4pyrc577d3s4hjawvxk-rustc-1.86.0/lib/rustlib/uninstall.sh
rustc> install: installing component 'rust-docs'
rustc>
rustc>     rust docs installed.
rustc>
rustc> Dist rust-docs-1.86.0-wasm32-unknown-unknown
rustc> 	finished in 5.061 seconds
rustc> Installing stage2 docs (wasm32-unknown-unknown)
rustc> install: uninstalling component 'rust-docs'
rustc> install: creating uninstall script at /nix/store/b7zqhjyx4zzcv4pyrc577d3s4hjawvxk-rustc-1.86.0/lib/rustlib/uninstall.sh
rustc> install: installing component 'rust-docs'
rustc>
rustc>     rust docs installed.
rustc>
rustc> Dist rust-docs-1.86.0-wasm32v1-none
rustc> 	finished in 0.384 seconds
rustc> Installing stage2 docs (wasm32v1-none)
rustc> install: uninstalling component 'rust-docs'
rustc> install: creating uninstall script at /nix/store/b7zqhjyx4zzcv4pyrc577d3s4hjawvxk-rustc-1.86.0/lib/rustlib/uninstall.sh
rustc> install: installing component 'rust-docs'
rustc>
rustc>     rust docs installed.
rustc>
rustc> Dist rust-docs-1.86.0-bpfel-unknown-none
rustc> 	finished in 0.332 seconds
rustc> Installing stage2 docs (bpfel-unknown-none)
rustc> install: uninstalling component 'rust-docs'
rustc> install: creating uninstall script at /nix/store/b7zqhjyx4zzcv4pyrc577d3s4hjawvxk-rustc-1.86.0/lib/rustlib/uninstall.sh
rustc> install: installing component 'rust-docs'
rustc>
rustc>     rust docs installed.
rustc>
rustc> Dist rust-docs-1.86.0-bpfeb-unknown-none
rustc> 	finished in 0.332 seconds
rustc> Installing stage2 docs (bpfeb-unknown-none)
rustc> install: uninstalling component 'rust-docs'
rustc> install: creating uninstall script at /nix/store/b7zqhjyx4zzcv4pyrc577d3s4hjawvxk-rustc-1.86.0/lib/rustlib/uninstall.sh
rustc> install: installing component 'rust-docs'
rustc>
rustc>     rust docs installed.
```
