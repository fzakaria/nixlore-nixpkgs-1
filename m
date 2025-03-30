From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker_28: init at 28.0.4
Date: Sun, 30 Mar 2025 16:09:31 +0000
Message-ID: <394653.patch.fd12c6f71fc9@nixpkgs.nixlore.dev>
In-Reply-To: <394653@nixpkgs.nixlore.dev>
References: <394653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394653/commits/fd12c6f71fc9b4a0850be1c731985baa2306d7c6
X-GitHub-Login: teutat3s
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
---
 .../applications/virtualization/docker/default.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                    |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 2f9e3d58aae5..926d6afcaa54 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -401,4 +401,18 @@ rec {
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
index b6f0798ba1e4..0d50bba6b56a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14128,6 +14128,7 @@ with pkgs;
     docker_25
     docker_26
     docker_27
+    docker_28
     ;
 
   docker = docker_27;
