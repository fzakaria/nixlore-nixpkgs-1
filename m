From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlepaddle: improve `src` eval error
Date: Wed, 03 Jan 2024 17:38:08 +0000
Message-ID: <278528.patch.9f2d6c03f57c@nixpkgs.nixlore.dev>
In-Reply-To: <278528@nixpkgs.nixlore.dev>
References: <278528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278528/commits/9f2d6c03f57ce77b084a494fba0a82bb0a52df7b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change eval raised an unrecoverable failure due to missing
attribute dereference:

    nix-repl> python3Packages.paddlepaddle.src
    error:
       … while evaluating the attribute 'paddlepaddle.src'

       error: attribute 'cp311' missing

       at pkgs/development/python-modules/paddlepaddle/default.nix:33:10:

           32|   allHashAndPlatform = import ./binary-hashes.nix;
           33|   hash = allHashAndPlatform."${stdenv.system}"."${cpuOrGpu}"."${pyShortVersion}"
             |          ^
           34|     ; #or (throw "${pname} has no binary-hashes.nix entry for '${stdenv.system}.${cpuOrGpu}.${pyShortVersion}' attribute");
       Did you mean one of cp310 or cp39?

After the change the error is raised via catchable `throw`:

    nix-repl> python3Packages.paddlepaddle.src
    error:
       … while evaluating the attribute 'paddlepaddle.src'
       error: paddlepaddle has no binary-hashes.nix entry for 'x86_64-linux.cpu.cp311' attribute

This allows for slightly easier scan for syntactic errors over
`nixpkgs`.
---
 pkgs/development/python-modules/paddlepaddle/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index b68c75d0c398..b9cc87b21e33 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -28,8 +28,10 @@ let
   version = "2.5.0";
   format = "wheel";
   pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
+  cpuOrGpu = if cudaSupport then "gpu" else "cpu";
   allHashAndPlatform = import ./binary-hashes.nix;
-  hash = allHashAndPlatform."${stdenv.system}"."${if cudaSupport then "gpu" else "cpu"}"."${pyShortVersion}";
+  hash = allHashAndPlatform."${stdenv.system}"."${cpuOrGpu}"."${pyShortVersion}"
+    or (throw "${pname} has no binary-hashes.nix entry for '${stdenv.system}.${cpuOrGpu}.${pyShortVersion}' attribute");
   platform = allHashAndPlatform."${stdenv.system}".platform;
   src = fetchPypi ({
     inherit version format hash platform;
