From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup package that just packages rustup
Date: Sat, 28 Sep 2024 00:14:23 +0000
Message-ID: <344976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344976
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rustup` package (maintainer @Mic92) also packages cargo, rustc and a whole bunch of other rust tools. There doesn't seem to be a way to install rustup alongside nixpkgs's own cargo and rustc..

I don't like the patched cargo version that rustup provides, that will read into rust-toolchain.toml files and unsollicitedly install toolchains etc. I want to use nixpkgs's cargo, but I want to have rustup available to easily build certain projects with other toolchain version manually, like `rustup run 1.29.0 cargo build` for example. This doesn't seem possible with the current `rustup` package provided.

Using home-manager, I can do something like this to overcome this, but it's an annoying workaround:
```
	home.shellAliases = {
		rustup = "${pkgs.rustup}/bin/rustup";
	};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344976
