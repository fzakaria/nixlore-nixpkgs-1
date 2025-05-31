From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.zstandard: add note explaining why we don't provide system zstd
Date: Sat, 31 May 2025 15:52:27 +0000
Message-ID: <412698.patch.5a24de05c237@nixpkgs.nixlore.dev>
In-Reply-To: <412698@nixpkgs.nixlore.dev>
References: <412698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412698/commits/5a24de05c237776b966b49fa1942167c1daab996
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zstandard/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index 5fed29b0bd37..d14c2b822797 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -32,6 +32,10 @@ buildPythonPackage rec {
 
   dependencies = lib.optionals isPyPy [ cffi ];
 
+  # python-zstandard depends on unstable zstd C APIs and may break with version mismatches,
+  # so we don't provide system zstd for this package
+  # https://github.com/indygreg/python-zstandard/blob/9eb56949b1764a166845e065542690942a3203d3/c-ext/backend_c.c#L137-L150
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
