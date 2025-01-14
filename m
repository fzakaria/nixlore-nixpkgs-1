From: "Daniel Silverstone" <dsilvers@digital-scurf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] rustup: Correct patchelf patch's use of create_dir
Date: Tue, 14 Jan 2025 05:37:56 +0000
Message-ID: <373641.patch.e2edeefa8cb8@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/e2edeefa8cb89b38ad0e2a7fc22bab8f9be696c3
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating a toolchain (rustup update stable) the previously
created wrapped ld.lld causes the new setup to fail.  This is
not ideal as it either is a spurious error, or it indicates
that the update has failed when it shouldn't have.

By using create_dir_all instead of create_dir, we avoid this problem.

Signed-off-by: Daniel Silverstone <dsilvers@digital-scurf.org>
(cherry picked from commit 375f84002b9901ea59a98f30b5af1b6a7b46f565)
---
 .../tools/rust/rustup/0001-dynamically-patchelf-binaries.patch  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
index c3d3b5f8d7b1..ecd8eb3837f9 100644
--- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
@@ -23,7 +23,7 @@ index dfccc661..85233f3b 100644
 +    let mut unwrapped_name = path.file_name().unwrap().to_string_lossy().to_string();
 +    unwrapped_name.push_str("-unwrapped");
 +    let unwrapped_dir = path.with_file_name(unwrapped_name);
-+    fs::create_dir(&unwrapped_dir).context("failed to create unwrapped directory")?;
++    fs::create_dir_all(&unwrapped_dir).context("failed to create unwrapped directory")?;
 +    let mut unwrapped_lld = unwrapped_dir;
 +    unwrapped_lld.push(dest_lld_path.file_name().unwrap());
 +    fs::rename(dest_lld_path, &unwrapped_lld).context("failed to move file")?;
