From: "Alan Parker Lue" <83985+aparkerlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.certifi: make robust to empty NIX_SSL_CERT_FILE
Date: Wed, 02 Apr 2025 21:48:08 +0000
Message-ID: <395607.patch.97d31baa72e2@nixpkgs.nixlore.dev>
In-Reply-To: <395607@nixpkgs.nixlore.dev>
References: <395607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395607/commits/97d31baa72e20494d44f7cd5d575e6b8cd82a70f
X-GitHub-Login: aparkerlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certifi/env.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certifi/env.patch b/pkgs/development/python-modules/certifi/env.patch
index 97a48b46e05f..1146e116a4a8 100644
--- a/pkgs/development/python-modules/certifi/env.patch
+++ b/pkgs/development/python-modules/certifi/env.patch
@@ -14,10 +14,10 @@ index 91f538b..1110ce0 100644
      _CACERT_CTX.__exit__(None, None, None)  # type: ignore[union-attr]
  
  
-+def get_cacert_path_from_environ():
++def get_cacert_path_from_environ() -> str | None:
 +    path = os.environ.get("NIX_SSL_CERT_FILE", None)
 +
-+    if path == "/no-cert-file.crt":
++    if path is None or path.strip() in ("", "/no-cert-file.crt"):
 +        return None
 +
 +    return path
