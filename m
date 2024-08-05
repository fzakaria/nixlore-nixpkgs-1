From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alire` tool fails to build on aarch64-darwin
Date: Mon, 05 Aug 2024 23:08:14 +0000
Message-ID: <332550.c2270068450@nixpkgs.nixlore.dev>
In-Reply-To: <332550@nixpkgs.nixlore.dev>
References: <332550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332550#issuecomment-2270068450
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build for `alire` on `aarch64-darwin` is empty (which suggests it's not a recent issue):
https://hydra.nixos.org/job/nixpkgs/trunk/alire.aarch64-darwin

Full log with eval
```text
error:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'alire-2.0.1'
         whose name attribute is located at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'alire-2.0.1'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:378:7:
          377|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          378|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          379|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while calling the 'getAttr' builtin
         at /builtin/derivation.nix:1:500:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'gprbuild-24.0.0'
         whose name attribute is located at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'gprbuild-24.0.0'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:378:7:
          377|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          378|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          379|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … while calling the 'getAttr' builtin
         at /builtin/derivation.nix:1:500:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'gnat-wrapper-12.4.0'
         whose name attribute is located at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'cc' of derivation 'gnat-wrapper-12.4.0'

       … while calling the 'getAttr' builtin
         at /builtin/derivation.nix:1:500:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       … while evaluating derivation 'gnat-12.4.0'
         whose name attribute is located at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'gnat-12.4.0'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/make-derivation.nix:378:7:
          377|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          378|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          379|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       … in the condition of the assert statement
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/lib/customisation.nix:352:23:
          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |                       ^
          353|           } //

       … while evaluating the attribute 'handled'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       … from call site
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/check-meta.nix:511:13:
          510|           else if valid == "no" then (
          511|             handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; }
             |             ^
          512|           )

       … while calling 'handleEvalIssue'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/check-meta.nix:269:38:
          268|
          269|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          270|     let

       … while calling the 'throw' builtin
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/check-meta.nix:281:8:
          280|         else throw;
          281|     in handler msg;
             |        ^
          282|

       … from call site
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/check-meta.nix:274:24:
          273|         else ''
          274|           Package ‘${getNameWithVersion attrs}’ in ${pos_str meta} ${errormsg}, refusing to evaluate.
             |                        ^
          275|

       … while calling 'getNameWithVersion'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/stdenv/generic/check-meta.nix:49:24:
           48|
           49|   getNameWithVersion = attrs: attrs.name or ("${attrs.pname or "«name-missing»"}-${attrs.version or "«version-missing»"}");
             |                        ^
           50|

       … while evaluating the attribute 'version'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/build-support/cc-wrapper/default.nix:301:3:
          300|     + (if name != "" then name else "${ccName}-wrapper");
          301|   version = optionalString (cc != null) ccVersion;
             |   ^
          302|

       … from call site
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/build-support/cc-wrapper/default.nix:301:13:
          300|     + (if name != "" then name else "${ccName}-wrapper");
          301|   version = optionalString (cc != null) ccVersion;
             |             ^
          302|

       … while calling 'optionalString'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/lib/strings.nix:677:5:
          676|     cond:
          677|     string: if cond then string else "";
             |     ^
          678|

       … from call site
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/build-support/cc-wrapper/default.nix:98:15:
           97|
           98|   ccVersion = getVersion cc;
             |               ^
           99|   ccName = removePrefix targetPrefix (getName cc);

       … while calling anonymous lambda
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/lib/strings.nix:1712:6:
         1711|     parse = drv: (parseDrvName drv).version;
         1712|   in x:
             |      ^
         1713|     if isString x

       … while evaluating the attribute 'version'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/development/compilers/gnat-bootstrap/default.nix:49:3:
           48|
           49|   version = "${gccVersion}${lib.optionalString (alireRevision!="") "-"}${alireRevision}";
             |   ^
           50|

       … while evaluating the attribute '"12"'
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/development/compilers/gnat-bootstrap/default.nix:28:5:
           27|     }.${stdenv.hostPlatform.system} or throwUnsupportedSystem;
           28|     "12" = {
             |     ^
           29|       gccVersion = "12.1.0";

       … in the right operand of the update (//) operator
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/development/compilers/gnat-bootstrap/default.nix:31:7:
           30|       alireRevision = "2";
           31|     } // {
             |       ^
           32|       x86_64-darwin = {

       … while calling the 'throw' builtin
         at /nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source/pkgs/development/compilers/gnat-bootstrap/default.nix:7:28:
            6| let
            7|   throwUnsupportedSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
             |                            ^
            8| in

       error: Unsupported system: aarch64-darwin
```
Chain of eval errors:
```text
       … while evaluating derivation 'alire-2.0.1'
       … while evaluating attribute 'nativeBuildInputs' of derivation 'alire-2.0.1'
       … while evaluating derivation 'gprbuild-24.0.0'
       … while evaluating attribute 'nativeBuildInputs' of derivation 'gprbuild-24.0.0'
       … while evaluating derivation 'gnat-wrapper-12.4.0'
       … while evaluating attribute 'cc' of derivation 'gnat-wrapper-12.4.0'
       … while evaluating derivation 'gnat-12.4.0'
       … while evaluating attribute 'nativeBuildInputs' of derivation 'gnat-12.4.0'
       … while evaluating the attribute 'handled'
       … while calling 'handleEvalIssue'
       … while calling the 'throw' builtin
       … while calling 'getNameWithVersion'
       … while evaluating the attribute 'version'
       … while calling 'optionalString'
       … while calling anonymous lambda
       … while evaluating the attribute 'version'
       … while evaluating the attribute '"12"'
       … while calling the 'throw' builtin
```
points to around here:
https://github.com/NixOS/nixpkgs/blob/75fa97a2856a7cfac6d8bffd9163cb2070cb1d52/pkgs/development/compilers/gnat-bootstrap/default.nix#L28-L42

Seems like `gnat` cannot be build on `aarch64-darwin`, because `gnat-bootstrap` does not have sources for it.
`gnat-bootstrap` lists platforms in that throw and `meta.platforms` correctly.
But `gnat` itself lists `aarch64-darwin` platform, but does not eval on it either:
https://hydra.nixos.org/job/nixpkgs/trunk/gnat.aarch64-darwin

---

PS, you need to ping `alire` maintainer in "Notify maintainers":
@atalii
