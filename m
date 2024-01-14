From: "Pratham Patel" <thefirst1322@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-greeter: include file cosmic-greeter.toml in the package
Date: Sun, 14 Jan 2024 16:33:28 +0000
Message-ID: <280965.patch.e36bebf0758f@nixpkgs.nixlore.dev>
In-Reply-To: <280965@nixpkgs.nixlore.dev>
References: <280965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280965/commits/e36bebf0758f7179ef0d4a4f8a8864317349f794
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cosmic-greeter.toml` file is necessary for starting the greeter
with `greetd`. It is included in the upstream
`cosmic-greeter.service`[0].

[0]: https://github.com/pop-os/cosmic-greeter/blob/2bc39394c9174e12d9cdd3abdde44cf6d98da653/debian/cosmic-greeter.service#L9
---
 pkgs/by-name/co/cosmic-greeter/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
index 754c181d9ff0..36b6d0fadf4c 100644
--- a/pkgs/by-name/co/cosmic-greeter/package.nix
+++ b/pkgs/by-name/co/cosmic-greeter/package.nix
@@ -48,6 +48,10 @@ rustPlatform.buildRustPackage rec {
     "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-greeter"
   ];
 
+  postInstall = ''
+    install -m644 -D cosmic-greeter.toml $out/etc/greetd/cosmic-greeter.toml
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/pop-os/cosmic-greeter";
     description = "Greeter for the COSMIC Desktop Environment";
