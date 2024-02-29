From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Thu, 29 Feb 2024 23:55:39 +0000
Message-ID: <282465.c1972169946@nixpkgs.nixlore.dev>
In-Reply-To: <282465@nixpkgs.nixlore.dev>
References: <282465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282465#issuecomment-1972169946
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, if you build with `cudaSupport = true`, the derivation doesn't even evaluate:

```
       … while evaluating derivation 'onnxruntime-1.16.3'
         whose name attribute is located at /nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source/pkgs/stdenv/generic/make-derivation.nix:353:7

       … while evaluating attribute 'cmakeFlags' of derivation 'onnxruntime-1.16.3'
         at /nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source/pkgs/stdenv/generic/make-derivation.nix:417:7:
          416|
          417|       cmakeFlags =
             |       ^
          418|         cmakeFlags

       … from call site
         at /nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source/pkgs/development/libraries/onnxruntime/default.nix:190:6:
          189|   ] ++ lib.optionals cudaSupport [
          190|     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" cutlass)
             |      ^
          191|     (lib.cmakeFeature "onnxruntime_CUDNN_HOME" cudaPackages.cudnn)

       … while calling 'cmakeFeature'
         at /nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source/lib/strings.nix:812:27:
          811|   */
          812|   cmakeFeature = feature: value:
             |                           ^
          813|     assert (lib.isString feature);

       error: assertion '((lib).isString value)' failed
       at /nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source/lib/strings.nix:814:5:
          813|     assert (lib.isString feature);
          814|     assert (lib.isString value);
             |     ^
          815|     cmakeOptionType "string" feature value;
```
