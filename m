From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nexusmods-app: fix intermittent test failure
Date: Tue, 16 Jul 2024 13:19:32 +0000
Message-ID: <327651.patch.da3659ad63e4@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651/commits/da3659ad63e43ed1e04ec7221c3f01527a9744f5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexusmods-app/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 96ade4af6ef9..6cb9dd5bc1ed 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -55,6 +55,9 @@ buildDotnetModule rec {
 
   postPatch = ''
     ln --force --symbolic "${lib.getExe _7zzWithOptionalUnfreeRarSupport}" src/ArchiveManagement/NexusMods.FileExtractor/runtimes/linux-x64/native/7zz
+
+    # for some reason these tests fail (intermittently?) with a zero timestamp
+    touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
   '';
 
   makeWrapperArgs = [
