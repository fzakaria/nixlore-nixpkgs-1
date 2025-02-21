From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim-dbee: build manually instead of using luarocks package
Date: Fri, 21 Feb 2025 18:05:05 +0000
Message-ID: <383940.rc1965961748@nixpkgs.nixlore.dev>
In-Reply-To: <383940.patch.70705198f662@nixpkgs.nixlore.dev>
References: <383940@nixpkgs.nixlore.dev> <383940.patch.70705198f662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383940#discussion_r1965961748
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    vendorHash = "sha256-U/3WZJ/+Bm0ghjeNUILsnlZnjIwk3ySaX3Rd4L9Z62A=";
> +    buildInputs = [
> +      arrow-cpp
> +      duckdb
> +    ];
> +
> +    doCheck = stdenv.hostPlatform.isLinux;

darwin platform is officially supported by upstream, not sure why tests fail

https://github.com/kndndrj/nvim-dbee/blob/9b7762788de74cfac1641b57354e4ce51baa7e5f/ci/targets.json#L13-L18

```
Running phase: checkPhase
# github.com/kndndrj/nvim-dbee/dbee/adapters.test
ld: warning: directory not found for option '-L/private/tmp/nix-build-dbee-lib-0.1.9.drv-0/dbee/vendor/github.com/marcboeker/go-duckdb/deps/darwin_arm64'
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /private/tmp/nix-build-dbee-lib-0.1.9.drv-0/dbee/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL    github.com/kndndrj/nvim-dbee/dbee/adapters      0.972s
FAIL
```
