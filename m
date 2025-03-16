From: "Noratrieb" <48135649+Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: fix rust-lld wrapper argument quoting
Date: Sun, 16 Mar 2025 20:09:11 +0000
Message-ID: <390475.patch.e078bbb383db@nixpkgs.nixlore.dev>
In-Reply-To: <390475@nixpkgs.nixlore.dev>
References: <390475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390475/commits/e078bbb383dbd10828e3b49a7504c23e16a7553f
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper script uses raw `$@`, which does not work when any of the
argument contains spaces. Use `"$@"` instead, which handles this
correctly.
---
 .../tools/rust/rustup/0001-dynamically-patchelf-binaries.patch  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
index 1eb93930d0a5..59fcf039795c 100644
--- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
@@ -39,7 +39,7 @@ index dfccc661..85233f3b 100644
 +set -eu -o pipefail +o posix
 +shopt -s nullglob
 +export PROG=\"{}\"
-+\"{}\" $@",
++\"{}\" \"$@\"",
 +        unwrapped_lld.to_string_lossy().to_string(),
 +        ld_wrapper_path.to_string_lossy().to_string(),
 +    );
