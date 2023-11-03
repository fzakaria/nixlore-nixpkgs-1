From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] mailman: disable tests explicitly
Date: Fri, 03 Nov 2023 10:31:30 +0000
Message-ID: <265198.patch.6464cb7bf7f5@nixpkgs.nixlore.dev>
In-Reply-To: <265198@nixpkgs.nixlore.dev>
References: <265198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265198/commits/6464cb7bf7f5aa348b1153783b71b423b7a22d55
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
index 963a8f7c36b9..8e93a439aad5 100644
--- a/pkgs/servers/mail/mailman/package.nix
+++ b/pkgs/servers/mail/mailman/package.nix
@@ -77,6 +77,12 @@ buildPythonPackage rec {
   # 'runner' scripts.
   dontWrapPythonPrograms = true;
 
+  # `setup.py check` causes a strange error.
+  # error: Command '['/nix/store/s6fgyqbk8vn1014daznm5kqx90xdn86x-python3-3.10.13/bin/python3.10', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp9yk3_jzi', '--quiet', 'flufl.lock>=5.1']' returned non-zero exit status 1.
+  # There are so many network related errors and it is difficult to run pytestCheckHook.
+  # (1822 failed, 164 passed, 2 xfailed, 26 warnings, 11 errors)
+  doCheck = false;
+
   meta = {
     homepage = "https://www.gnu.org/software/mailman/";
     description = "Free software for managing electronic mail discussion and newsletter lists";
