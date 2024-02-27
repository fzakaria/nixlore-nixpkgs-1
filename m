From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: init at 0.4.2
Date: Tue, 27 Feb 2024 15:13:25 +0000
Message-ID: <288956.rc1504412910@nixpkgs.nixlore.dev>
In-Reply-To: <288956.rc1504189244@nixpkgs.nixlore.dev>
References: <288956@nixpkgs.nixlore.dev> <288956.rc1504189244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288956#discussion_r1504412910
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/threefoldtech/mycelium";
> +    changelog = "https://github.com/threefoldtech/mycelium/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "mycelium";

@flokli only on x86_64-linux, on aarch64-linux I get the following:

```
mycelium>    Compiling futures-channel v0.3.30
mycelium> error: linker `aarch64-linux-gnu-gcc` not found
mycelium>   |
mycelium>   = note: No such file or directory (os error 2)
mycelium> error: could not compile `proc-macro2` (build script) due to previous error
mycelium> warning: build failed, waiting for other jobs to finish...
mycelium> error: could not compile `serde` (build script) due to previous error
mycelium> error: could not compile `thiserror` (build script) due to previous error
mycelium> error: could not compile `libc` (build script) due to previous error
mycelium> error: could not compile `libc` (build script) due to previous error
mycelium> error: could not compile `network-interface` (build s
cript) due to previous error
mycelium> error: could not compile `anyhow` (build script) due to previous error
mycelium> error: could not compile `serde_json` (build script) due to previous error
mycelium> error: could not compile `async-trait` (build script) due to previous error
mycelium> error: could not compile `rustls` (build script) due to previous error
mycelium> error: could not compile `semver` (build script) due to previous error
mycelium> error: could not compile `rustix` (build script) due to previous error
mycelium> error: could not compile `httparse` (build script) due to previous error
mycelium> error: could not compile `rustversion` (build script) due to previous error
mycelium> error: could not compile `typenum` (build script) due to previous error
mycelium> error: could not compile `paste` (build script) due to previous error
```
