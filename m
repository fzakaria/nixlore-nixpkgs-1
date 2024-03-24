From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: d2
Date: Sun, 24 Mar 2024 10:31:49 +0000
Message-ID: <298590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298590
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

`nix build nixpkgs/nixos-unstable#d2`

### Build log

https://hydra.nixos.org/build/253624537/nixlog/1
```
...
Running phase: checkPhase
ok      oss.terrastruct.com/d2/d2ast    0.108s
ok      oss.terrastruct.com/d2/d2chaos  0.228s
ok      oss.terrastruct.com/d2/d2cli    0.042s
ok      oss.terrastruct.com/d2/d2compiler       0.436s
ok      oss.terrastruct.com/d2/d2exporter       0.876s
ok      oss.terrastruct.com/d2/d2format 0.016s
ok      oss.terrastruct.com/d2/d2graph  0.020s
--- FAIL: TestCompile (0.00s)
    --- FAIL: TestCompile/imports (0.20s)
        --- FAIL: TestCompile/imports/errors (0.00s)
            --- FAIL: TestCompile/imports/errors/escape (0.01s)
                import_test.go:235: 
                    --- a/build/ts_d2_diff944149770/exp
                    +++ b/build/ts_d2_diff944149770/got
                    @@ -1 +1 @@
                    -index.d2:1:1: failed to import "../x.d2": stat ../x.d2: invalid argument
                    \ No newline at end of file
                    +index.d2:1:1: failed to import "../x.d2": open ../x.d2: invalid argument
                    \ No newline at end of file
FAIL
FAIL    oss.terrastruct.com/d2/d2ir     0.253s
FAIL
```

### Notify maintainers

@dit7ya @kashw2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298590
