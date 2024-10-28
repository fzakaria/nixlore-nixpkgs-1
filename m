From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tesnsorflow: fix evaulation error
Date: Mon, 28 Oct 2024 09:47:38 +0000
Message-ID: <351846.patch.7451482dbe2f@nixpkgs.nixlore.dev>
In-Reply-To: <351846@nixpkgs.nixlore.dev>
References: <351846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351846/commits/7451482dbe2fc2108b65b554d2a27047c4292e11
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove invalid argument grpc argument from override as it was removed in
8fbfbf557a7aae568bf492710c34c9e75def8bf3
---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f31d47437aaa..18ad97b7293a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15478,7 +15478,6 @@ self: super: with self; {
       };
       grpcioTF = self.grpcio.override {
         protobuf = protobufTF;
-        grpc = grpcTF;
       };
       tensorboard-plugin-profileTF = self.tensorboard-plugin-profile.override {
         protobuf = protobuf-pythonTF;
