From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asak: install man page
Date: Sun, 22 Dec 2024 13:25:12 +0000
Message-ID: <367372.patch.525e4d6dc672@nixpkgs.nixlore.dev>
In-Reply-To: <367372@nixpkgs.nixlore.dev>
References: <367372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367372/commits/525e4d6dc6720c77d3cd58e8da9ca6a12e93a055
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asak/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/asak/package.nix b/pkgs/by-name/as/asak/package.nix
index 5fe6039f39dd..fdfce87a92f9 100644
--- a/pkgs/by-name/as/asak/package.nix
+++ b/pkgs/by-name/as/asak/package.nix
@@ -32,6 +32,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
+    installManPage target/man/asak.1
+
     installShellCompletion --cmd asak \
       --bash target/completions/asak.bash \
       --fish target/completions/asak.fish \
