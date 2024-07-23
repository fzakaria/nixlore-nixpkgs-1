From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rename --tag to --repo_tag ?
Date: Tue, 23 Jul 2024 14:50:49 +0000
Message-ID: <329425.patch.f23c606e3aa7@nixpkgs.nixlore.dev>
In-Reply-To: <329425@nixpkgs.nixlore.dev>
References: <329425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329425/commits/f23c606e3aa7c27be3e8a65da2684a27da8c5ef5
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/stream_layered_image.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
index 56e56032ec59..d3778625ccdf 100644
--- a/pkgs/build-support/docker/stream_layered_image.py
+++ b/pkgs/build-support/docker/stream_layered_image.py
@@ -334,7 +334,8 @@ Docker Image Specification v1.2 as reference [1].
     """,
     )
     arg_parser.add_argument(
-        "--tag", "-t", type=str, help="Override the tag from the configuration"
+        "--repo_tag", "-t", type=str,
+        help="Override the RepoTags from the configuration"
     )
 
     args = arg_parser.parse_args()
@@ -413,7 +414,7 @@ Docker Image Specification v1.2 as reference [1].
         manifest_json = [
             {
                 "Config": image_json_path,
-                "RepoTags": [args.tag or conf["repo_tag"]],
+                "RepoTags": [args.repo_tag or conf["repo_tag"]],
                 "Layers": [layer.path for layer in layers],
             }
         ]
