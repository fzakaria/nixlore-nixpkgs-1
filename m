From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: SIGILL illegal instruction on aarch64-linux
Date: Sun, 26 Jan 2025 16:55:31 +0000
Message-ID: <375943.c2614504312@nixpkgs.nixlore.dev>
In-Reply-To: <375943@nixpkgs.nixlore.dev>
References: <375943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375943#issuecomment-2614504312
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing.

I think I've identified the issue. If you were to build tag v1.6.4 with `BUILD_RE2_WASM=1` that'd build with the wasm implementation rather than linking to `re2` which I think would cause the crash

crowdsec - `go.mod` - `github.com/wasilibs/go-re2 v1.7.0`
https://github.com/crowdsecurity/crowdsec/blob/v1.6.4/go.mod#L83C2-L83C35

wasilibs/go-re2 - `go.mod` - `github.com/tetratelabs/wazero v1.8.0`
https://github.com/wasilibs/go-re2/blob/v1.7.0/go.mod#L6

https://github.com/wasilibs/go-re2/issues/136#issuecomment-2503638269

At some point I'll adjust the build to link to `re2` properly by default as it's more performant anyway.
