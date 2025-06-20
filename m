From: "Tom Jankauski" <tomjankauski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: use python 3.12 temporarily
Date: Fri, 20 Jun 2025 20:39:03 +0000
Message-ID: <418533.patch.dc86320b389b@nixpkgs.nixlore.dev>
In-Reply-To: <418533@nixpkgs.nixlore.dev>
References: <418533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418533/commits/dc86320b389bbc55e7c9035e235de00c3fa98c40
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 340860d37454..1ece1a8cbfea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9724,7 +9724,9 @@ with pkgs;
     hdf5 = hdf5.override { usev110Api = true; };
   };
 
-  vllm = with python3Packages; toPythonApplication vllm;
+  # Temporarily use python 3.12
+  # See: https://github.com/vllm-project/vllm/issues/12083
+  vllm = with python312Packages; toPythonApplication vllm;
 
   vte-gtk4 = vte.override {
     gtkVersion = "4";
