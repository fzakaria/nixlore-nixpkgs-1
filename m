From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: sed -i 's/--replace /--replace-fail /g'
Date: Sat, 16 Nov 2024 11:43:38 +0000
Message-ID: <356120.c2480533282@nixpkgs.nixlore.dev>
In-Reply-To: <356120@nixpkgs.nixlore.dev>
References: <356120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356120#issuecomment-2480533282
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This found something.
```
substituteStream() in derivation llvm-18.1.8: ERROR: pattern \$\{_IMPORT_PREFIX\}/lib/lib doesn't match anything in file '/nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/lib/cmake/llvm/LLVMExports-release.cmake'
error: builder for '/nix/store/h33lrkhshp6bsvc5jpc3hj2vhq2q2z3d-llvm-18.1.8.drv' failed with exit code 1;
       last 10 log lines:
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicsAArch64.h
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicsNVPTX.h
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicsMips.h
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicsRISCV.h
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicsHexagon.h
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicEnums.inc
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/include/llvm/IR/IntrinsicsR600.h
       > -- Installing: /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/lib/cmake/llvm/LLVMConfigExtensions.cmake
       > Moving /nix/store/5lmqdjyb191n4gy0zik1cxqlilmvn6zq-llvm-18.1.8/bin/llvm-config to /nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/bin/llvm-config
       > substituteStream() in derivation llvm-18.1.8: ERROR: pattern \$\{_IMPORT_PREFIX\}/lib/lib doesn't match anything in file '/nix/store/7jc77afrqsszz1frmxrcmwf0ka8j6wzx-llvm-18.1.8-dev/lib/cmake/llvm/LLVMExports-release.cmake'
       For full logs, run 'nix-store -l /nix/store/h33lrkhshp6bsvc5jpc3hj2vhq2q2z3d-llvm-18.1.8.drv'.
```

This commit introduced a subtle error in the replacement.

https://github.com/NixOS/nixpkgs/commit/7869d1654517c028aa76fc1dedc9b5ac301a867a#diff-0cdba49d4ff4923a2e1d9368cc63521811510568ce3e73699fc76157fc9bb57dL143-R157

```diff
@@ -134,20 +152,19 @@ in stdenv.mkDerivation (rec {
-    substituteInPlace "$out/lib/cmake/llvm/LLVMExports-${if debugVersion then "debug" else "release"}.cmake" \
-      --replace "\''${_IMPORT_PREFIX}/lib/libLLVM-" "$lib/lib/libLLVM-"
+    substituteInPlace "$dev/lib/cmake/llvm/LLVMExports-${if debugVersion then "debug" else "release"}.cmake" \
+      --replace "\''${_IMPORT_PREFIX}/lib/lib" "$lib/lib/lib" \
```

Looks like a second 'lib/' was retained unintentionally.

At least in llvm 18, the text "_IMPORT_PREFIX" doesn't appear, so I'm inclined to drop it.
