From: "Carl Hjerpe" <git@hjerpe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] awscli2: Set pyproject to true for urllib override
Date: Thu, 23 Nov 2023 02:03:50 +0000
Message-ID: <269351.patch.8307a0c0cbbd@nixpkgs.nixlore.dev>
In-Reply-To: <269351@nixpkgs.nixlore.dev>
References: <269351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269351/commits/8307a0c0cbbd79ad4e9af0bb4438b075e2dc8b2d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyproject should be true now, it'll fall back to setuptools as long as
it's included as a nativeBuildInput.

Co-authored-by: P. <WolfangAukang@users.noreply.github.com>
(cherry picked from commit 74944cd7aae3f4eed47ffac855adafbe6347c463)
---
 pkgs/tools/admin/awscli2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index b59f702701f7..be0947143198 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -20,7 +20,10 @@ let
         };
       });
       urllib3 = prev.urllib3.overridePythonAttrs (prev: {
-        format = "setuptools";
+        pyproject = true;
+        nativeBuildInputs = with python3.pkgs; [
+          setuptools
+        ];
         src = prev.src.override {
           version = "1.26.18";
           hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
