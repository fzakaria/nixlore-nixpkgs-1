From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: rm broken tests with cudaSupport
Date: Sun, 01 Jun 2025 09:26:52 +0000
Message-ID: <382920.c2926892852@nixpkgs.nixlore.dev>
In-Reply-To: <382920@nixpkgs.nixlore.dev>
References: <382920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382920#issuecomment-2926892852
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get
> 
> ```
> error: attribute 'cudaSupport' missing
>        at /nix/store/8nb5z8dq0iqf71w2jr8vpb2gmyp8iqdc-source/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix:118:34:
>           117|     "test_long_img"
>           118|   ] ++ lib.optionals onnxruntime.cudaSupport [
>              |                                  ^
>           119|     # segfault when built with cuda support but GPU is not availaible in build environment
> ```

I got it too after applying to latest nixos-25.05 (7282cb574e0607e65224d33be8241eae7cfe0979). Turned out to be easy to fix.

```
diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 1de9d7d92c42..bd6dfa466caa 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage {
   format = "wheel";
   src = onnxruntime.dist;
 
+  passthru = { inherit (onnxruntime) cudaSupport; };
+
   unpackPhase = ''
     cp -r $src dist
     chmod +w dist
```
