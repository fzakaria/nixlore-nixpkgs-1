From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuget-to-nix: add meta.mainProgram
Date: Wed, 09 Oct 2024 10:34:00 +0000
Message-ID: <347459.patch.995ee2fa2ca5@nixpkgs.nixlore.dev>
In-Reply-To: <347459@nixpkgs.nixlore.dev>
References: <347459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347459/commits/995ee2fa2ca54fb6d46f0a03b9ab4172260c2e3e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/nuget-to-nix/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index 52f5f9906ba1..6a746d30a8ff 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -28,7 +28,10 @@ runCommandLocal "nuget-to-nix" {
     ];
   };
 
-  meta.description = "Convert a nuget packages directory to a lockfile for buildDotnetModule";
+  meta = {
+    description = "Convert a nuget packages directory to a lockfile for buildDotnetModule";
+    mainProgram = "nuget-to-nix";
+  };
 } ''
   install -Dm755 $script $out/bin/nuget-to-nix
 ''
