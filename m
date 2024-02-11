From: "Wint3rmute" <Wint3rmute@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] nixos/modules/security/wrappers: limit argv0 to 512 bytes (#285593)
Date: Sun, 11 Feb 2024 16:54:31 +0000
Message-ID: <288078.patch.e3b81cedd4a0@nixpkgs.nixlore.dev>
In-Reply-To: <288078@nixpkgs.nixlore.dev>
References: <288078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288078/commits/e3b81cedd4a07cecb2a00d9e6da1f8c04d85fd8a
X-GitHub-Login: Wint3rmute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mitigates CVE-2023-6246, crucially without a mass-rebuild.

Change-Id: I762a0d489ade88dafd3775d54a09f555dc8c2527
(cherry picked from commit b4c9840652ec2fa8ac59b14a9b0349f5e474e07c)

Co-authored-by: edef <edef@edef.eu>
---
 nixos/modules/security/wrappers/wrapper.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index 3277e7ef6f79..3e126875c687 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -172,6 +172,13 @@ static int make_caps_ambient(const char *self_path) {
 int main(int argc, char **argv) {
     ASSERT(argc >= 1);
 
+    // argv[0] goes into a lot of places, to a far greater degree than other elements
+    // of argv. glibc has had buffer overflows relating to argv[0], eg CVE-2023-6246.
+    // Since we expect the wrappers to be invoked from either $PATH or /run/wrappers/bin,
+    // there should be no reason to pass any particularly large values here, so we can
+    // be strict for strictness' sake.
+    ASSERT(strlen(argv[0]) < 512);
+
     int debug = getenv(wrapper_debug) != NULL;
 
     // Drop insecure environment variables explicitly
