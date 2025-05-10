From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependabot-cli.withDockerImages: fix build
Date: Sat, 10 May 2025 22:07:54 +0000
Message-ID: <405991.patch.151fd9f845d5@nixpkgs.nixlore.dev>
In-Reply-To: <405991@nixpkgs.nixlore.dev>
References: <405991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405991/commits/151fd9f845d5e6fccaf5d32be10d37ad787a7328
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been broken for a while as the updater doesn't do the needful thing to update them.

Detected with https://github.com/NixOS/nixpkgs-vet/pull/157 some time ago but I didn't get a chance to take a look until now.

nixos/nixpkgs#405049 was the most recent dependabot update.
---
 pkgs/by-name/de/dependabot-cli/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
index 8cd5f55696fb..240b096997e7 100644
--- a/pkgs/by-name/de/dependabot-cli/package.nix
+++ b/pkgs/by-name/de/dependabot-cli/package.nix
@@ -15,23 +15,25 @@ let
 
   # vv Also update this vv
   tag = "nixpkgs-dependabot-cli-${version}";
+
   updateJobProxy = dockerTools.pullImage {
     imageName = "ghcr.io/github/dependabot-update-job-proxy/dependabot-update-job-proxy";
     # Get these hashes from
     # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/github/dependabot-update-job-proxy/dependabot-update-job-proxy --image-tag latest --final-image-name dependabot-update-job-proxy --final-image-tag ${tag}
-    imageDigest = "sha256:cc4a9b7db8ddf3924b6c25cc8a74d9937bf803e64733035809862a1c0a6df984";
-    sha256 = "0wkr0rac7dp1080s4zik5yzi5967gkfylly2148ipgw50sp0sq8s";
+    imageDigest = "sha256:3030ba5ff8f556e47016fca94d81c677b5c6abde99fef228341e1537588e503a";
+    hash = "sha256-RiXUae5ONScoDu85L6BEf3T4JodBYha6v+d9kWl8oWc=";
 
     # Don't update this, it's used to refer to the imported image later
     finalImageName = "dependabot-update-job-proxy";
     finalImageTag = tag;
   };
+
   updaterGitHubActions = dockerTools.pullImage {
     imageName = "ghcr.io/dependabot/dependabot-updater-github-actions";
     # Get these hashes from
     # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/dependabot/dependabot-updater-github-actions --image-tag latest --final-image-name dependabot-updater-github-actions --final-image-tag ${tag}
-    imageDigest = "sha256:6665b3e26ef97577e83f2dfd0007a73c02b003126e72c0b4b196fe570088ed93";
-    sha256 = "0q7w3yp49wb70gkjjl2syvs75hm1jkva2qslzckwxh73z0kq2z0q";
+    imageDigest = "sha256:a356576adbec11bc34b142b6ef69a5856a09dc3654bdc9f9b046c08ee2d73ff8";
+    hash = "sha256-zqydb2v39xiSBT5ayWEacD0NIH6LoFX8lkRcCKppH08=";
 
     # Don't update this, it's used to refer to the imported image later
     finalImageName = "dependabot-updater-github-actions";
