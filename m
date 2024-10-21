From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garble: fix build
Date: Mon, 21 Oct 2024 11:22:55 +0000
Message-ID: <345252.c2426395963@nixpkgs.nixlore.dev>
In-Reply-To: <345252@nixpkgs.nixlore.dev>
References: <345252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345252#issuecomment-2426395963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `darwin`:
```
Building subPackage ./scripts
package mvdan.cc/garble/scripts: build constraints exclude all Go files in /private/tmp/nix-build-garble-0.13.0.drv-1/source/scripts
Running phase: checkPhase
panic: cannot start proxy: cannot listen on "localhost:0": listen tcp: lookup localhost: no such host

goroutine 1 [running]:
mvdan.cc/garble.garbleMain.Run({0x1400016fcc8?})
        /private/tmp/nix-build-garble-0.13.0.drv-1/source/main_test.go:59 +0xc8
github.com/rogpeppe/go-internal/testscript.RunMain({0x105730d80, 0x140001f4460}, 0x1400016fe68)
        /private/tmp/nix-build-garble-0.13.0.drv-1/source/vendor/github.com/rogpeppe/go-internal/testscript/exe.go:100 +0x5e8
mvdan.cc/garble.TestMain(0x140001f4460)
        /private/tmp/nix-build-garble-0.13.0.drv-1/source/main_test.go:46 +0x114
main.main()
        _testmain.go:55 +0x98
FAIL    mvdan.cc/garble 0.238s
FAIL
```
Try to add `__darwinAllowLocalNetworking = true;`.
