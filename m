From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Tue, 12 Nov 2024 21:29:55 +0000
Message-ID: <355486.c2471623000@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2471623000
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In a typical devshell, DEVELOPER_DIR and maybe also SDKROOT are probably unnecessary

These are used by the new Darwin SDK implementation to locate the SDK. If they are unset, `clang` in nixpkgs will fall back to a default SDK, but it won’t be possible to use a non-default SDK. It may also break other language tooling (like Zig and `bindgen` for Rust). In general, Darwin support in nixpkgs is changing to work more like a native toolchain because that’s what things expect, which means relying on these standard variables and an SDK that is set up more like a native one.
