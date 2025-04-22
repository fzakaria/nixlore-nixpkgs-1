From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 22 Apr 2025 12:15:48 +0000
Message-ID: <388735.rc2053990725@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2050287083@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2050287083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2053990725
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # build-system
> +  setuptools,
> +  setuptools-scm,
> +
> +  accelerate,
> +  build,
> +  datasets,
> +  deepspeed ? null,

`deepspeed` does not support Darwin, so it should not be available on that platform.

I now see that it is not packaged in Nixpkgs yet anyways, so I suggest to comment it out.

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+deepspeed&type=code

![image](https://github.com/user-attachments/assets/1d55c729-64cf-4c78-91e7-9dd9adb6f73c)

```patch
diff --git a/pkgs/development/python-modules/cut-cross-entropy/default.nix b/pkgs/development/python-modules/cut-cross-entropy/default.nix
index 78377f8e9c4a..3e4a8f4060bb 100644
--- a/pkgs/development/python-modules/cut-cross-entropy/default.nix
+++ b/pkgs/development/python-modules/cut-cross-entropy/default.nix
@@ -9,7 +9,6 @@
   setuptools-scm,
   accelerate,
   datasets,
-  deepspeed ? null,
   fire,
   huggingface-hub,
   pandas,
@@ -63,10 +62,11 @@ buildPythonPackage rec {
         pandas
         tqdm
         transformers
-      ]
-      ++ lib.optionals (!stdenv.isDarwin) [
-        deepspeed
       ];
+      # `deepspeed` is not yet packaged in nixpkgs
+      # ++ lib.optionals (!stdenv.isDarwin) [
+      #   deepspeed
+      # ];
   };
 
   nativeCheckInputs = [ pytestCheckHook ];

```
