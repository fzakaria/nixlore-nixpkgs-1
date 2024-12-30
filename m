From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duplicity: Disable pydrive2 support
Date: Mon, 30 Dec 2024 03:18:26 +0000
Message-ID: <369289.patch.3b6ea0172468@nixpkgs.nixlore.dev>
In-Reply-To: <369289@nixpkgs.nixlore.dev>
References: <369289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369289/commits/3b6ea0172468824acf24824af7f81dc758530eab
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not currently work due to pyopenssl incompatibility.
---
 pkgs/by-name/du/duplicity/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 6417b0b8f1db..1b2e9ed23c2b 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -88,7 +88,8 @@ let
         paramiko
         pyasn1
         pycrypto
-        pydrive2
+        # Currently marked as broken.
+        # pydrive2
         future
       ]
       ++ paramiko.optional-dependencies.invoke;
