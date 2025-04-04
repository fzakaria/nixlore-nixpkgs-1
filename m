From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker_28: init at 28.0.4
Date: Fri, 04 Apr 2025 10:26:20 +0000
Message-ID: <395992.patch.def7c4179c39@nixpkgs.nixlore.dev>
In-Reply-To: <395992@nixpkgs.nixlore.dev>
References: <395992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395992/commits/def7c4179c39541651a253d390c77c78aa69715b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/docker/cli/compare/v27.5.1...v28.0.4
https://github.com/moby/moby/compare/v27.5.1...v28.0.4

Milestones / Changelogs:
28.0.0
https://github.com/docker/cli/issues?q=is%3Aclosed+milestone%3A28.0.0
https://github.com/moby/moby/issues?q=is%3Aclosed+milestone%3A28.0.0
28.0.1
https://github.com/docker/cli/issues?q=is%3Aclosed+milestone%3A28.0.1
https://github.com/moby/moby/issues?q=is%3Aclosed+milestone%3A28.0.1
28.0.2
https://github.com/docker/cli/issues?q=is%3Aclosed+milestone%3A28.0.2
https://github.com/moby/moby/issues?q=is%3Aclosed+milestone%3A28.0.2
28.0.3
https://github.com/docker/cli/issues?q=is%3Aclosed+milestone%3A28.0.3
https://github.com/moby/moby/issues?q=is%3Aclosed+milestone%3A28.0.3
28.0.4
https://github.com/docker/cli/issues?q=is%3Aclosed+milestone%3A28.0.4
https://github.com/moby/moby/issues?q=is%3Aclosed+milestone%3A28.0.4

(cherry picked from commit fd12c6f71fc9b4a0850be1c731985baa2306d7c6)
---
 .../applications/virtualization/docker/default.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                    |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 7ef6b9ed0ada..17f37c5231b1 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -451,4 +451,18 @@ rec {
     tiniHash = "sha256-ZDKu/8yE5G0RYFJdhgmCdN3obJNyRWv6K/Gd17zc1sI=";
   };
 
+  docker_28 = callPackage dockerGen rec {
+    version = "28.0.4";
+    cliRev = "v${version}";
+    cliHash = "sha256-DLUcmxbCxJs3EA96SGaesA+GzvHq6DC2vrGe5PvA0dE=";
+    mobyRev = "v${version}";
+    mobyHash = "sha256-yvz8MUOU61OuphPaIDu6+1wsbCXkIxJYQKK0fhcVwp0=";
+    runcRev = "v1.2.6";
+    runcHash = "sha256-XMN+YKdQOQeOLLwvdrC6Si2iAIyyHD5RgZbrOHrQE/g=";
+    containerdRev = "v1.7.27";
+    containerdHash = "sha256-H94EHnfW2Z59KcHcbfJn+BipyZiNUvHe50G5EXbrIps=";
+    tiniRev = "v0.19.0";
+    tiniHash = "sha256-ZDKu/8yE5G0RYFJdhgmCdN3obJNyRWv6K/Gd17zc1sI=";
+  };
+
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2add9f5e2192..6f82737a07b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15227,6 +15227,7 @@ with pkgs;
     docker_25
     docker_26
     docker_27
+    docker_28
     ;
 
   docker = docker_27;
