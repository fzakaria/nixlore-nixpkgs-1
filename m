From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gqlgenc: add versionCheckHook
Date: Tue, 15 Apr 2025 23:43:43 +0000
Message-ID: <398878.rc2045716122@nixpkgs.nixlore.dev>
In-Reply-To: <398878.patch.79a6b7912bcd@nixpkgs.nixlore.dev>
References: <398878@nixpkgs.nixlore.dev> <398878.patch.79a6b7912bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398878#discussion_r2045716122
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gq/gqlgenc/package.nix b/pkgs/by-name/gq/gqlgenc/package.nix
> @@ -19,6 +20,10 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-h3ePmfRkGqVXdtjX2cU5y2HnX+VkmTWNwrEkhLAmrlU=";
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +

Check failed on my environment (aarch64-darwin).

```
--- FAIL: TestLoadConfig_LoadSchema (0.00s)
    --- FAIL: TestLoadConfig_LoadSchema/correct_schema (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 17 [running]:
testing.tRunner.func1.2({0x10499c5a0, 0x1400003c8e0})
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1734 +0x1ac
testing.tRunner.func1()
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1737 +0x334
panic({0x10499c5a0?, 0x1400003c8e0?})
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/runtime/panic.go:792 +0x124
net/http/httptest.newLocalListener()
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x104a43fa0, 0x140002180c0})
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/Yamashou/gqlgenc/config.newMockRemoteServer(0x14000102380, {0x1049ad840, 0x104a41670})
        /private/tmp/nix-build-gqlgenc-0.32.0.drv-0/source/config/config_test.go:142 +0xb4
github.com/Yamashou/gqlgenc/config.TestLoadConfig_LoadSchema.func1(0x14000102380)
        /private/tmp/nix-build-gqlgenc-0.32.0.drv-0/source/config/config_test.go:101 +0x40
testing.tRunner(0x14000102380, 0x104a40120)
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1792 +0xe4
created by testing.(*T).Run in goroutine 8
        /nix/store/fd2s1z3why92qn8w7j6r0xlarikpv27v-go-1.24.2/share/go/src/testing/testing.go:1851 +0x374
FAIL    github.com/Yamashou/gqlgenc/config      0.301s
```

```suggestion
  # Tests start http servers which need to bind to local addresses:
  # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
  __darwinAllowLocalNetworking = true;
```
