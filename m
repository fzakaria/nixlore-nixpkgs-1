From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] mobilizon: fix media proxy
Date: Fri, 28 Feb 2025 01:55:16 +0000
Message-ID: <385695.patch.d5825c8c7d66@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/d5825c8c7d661e5d7f05707cbaba7b296d41f95d
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee6d5667792ff6f20c33b967785cd5110558238a)
---
 .../mobilizon/0002-fix-media-proxy.patch      | 19 +++++++++++++++++++
 pkgs/servers/mobilizon/default.nix            | 17 +++++++++++++----
 2 files changed, 32 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/servers/mobilizon/0002-fix-media-proxy.patch

diff --git a/pkgs/servers/mobilizon/0002-fix-media-proxy.patch b/pkgs/servers/mobilizon/0002-fix-media-proxy.patch
new file mode 100644
index 000000000000..9641dd3d60ac
--- /dev/null
+++ b/pkgs/servers/mobilizon/0002-fix-media-proxy.patch
@@ -0,0 +1,19 @@
+diff --git a/lib/web/proxy/reverse_proxy.ex b/lib/web/proxy/reverse_proxy.ex
+index 8a78ef27..788ccc30 100644
+--- a/lib/web/proxy/reverse_proxy.ex
++++ b/lib/web/proxy/reverse_proxy.ex
+@@ -187,9 +187,13 @@ defmodule Mobilizon.Web.ReverseProxy do
+   @spec response(Plug.Conn.t(), any(), String.t(), pos_integer(), list(tuple()), Keyword.t()) ::
+           Plug.Conn.t()
+   defp response(conn, client, url, status, headers, opts) do
++    headers = build_resp_headers(headers, opts)
++    # Fix HTTP/1.1 protocol violation: content-length can't be combined with chunked encoding
++    headers = Enum.reject(headers, fn {k, _} -> k == "content-length" end)
++
+     result =
+       conn
+-      |> put_resp_headers(build_resp_headers(headers, opts))
++      |> put_resp_headers(headers)
+       |> send_chunked(status)
+       |> chunk_reply(client, opts)
+ 
\ No newline at end of file
diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
index efd40acbfeef..f8ae27a81ece 100644
--- a/pkgs/servers/mobilizon/default.nix
+++ b/pkgs/servers/mobilizon/default.nix
@@ -19,10 +19,19 @@ in
 mixRelease rec {
   inherit (common) pname version src;
 
-  # Version 5.1.1 failed to bump their internal package version,
-  # which causes issues with static file serving in the NixOS module.
-  # See https://github.com/NixOS/nixpkgs/pull/370277
-  patches = [ ./0001-fix-version.patch ];
+  patches = [
+    # Version 5.1.1 failed to bump their internal package version,
+    # which causes issues with static file serving in the NixOS module.
+    # See https://github.com/NixOS/nixpkgs/pull/370277
+    ./0001-fix-version.patch
+    # Mobilizon uses chunked Transfer-Encoding for the media proxy but also
+    # sets the Content-Length header. This is a HTTP/1.1 protocol violation
+    # and results in nginx >=1.24 rejecting the response with this error:
+    # 'upstream sent "Content-Length" and "Transfer-Encoding" headers at the same
+    # time while reading response header from upstream'
+    # Upstream PR: https://framagit.org/framasoft/mobilizon/-/merge_requests/1604
+    ./0002-fix-media-proxy.patch
+  ];
 
   nativeBuildInputs = [
     git
