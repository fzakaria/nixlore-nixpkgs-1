From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rabbitmq-server: Fix building on Darwin
Date: Tue, 07 Jan 2025 18:03:33 +0000
Message-ID: <371871.patch.f461832217ac@nixpkgs.nixlore.dev>
In-Reply-To: <371871@nixpkgs.nixlore.dev>
References: <371871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371871/commits/f461832217ace2927e5163a5f7b9a4321e9cc76b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, settin HOME=/build before calling rabbitmqctl doesn't work:
it produces an error while trying to create a file in /build because the
/build directory doesn't exist. It also doesn't work when building using
"nix develop". So, we set HOME=$TMPDIR instead which does work in those
cases.

(cherry picked from commit 1ebba6131b4558087d93eb5004003d8082c1b4b4)
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 1901cfc6ff3d..7bd05c978507 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
-    out="$(env - LANG=C.utf8 HOME=/build ${placeholder "out"}/bin/rabbitmqctl version)"
+    out="$(env - LANG=C.utf8 HOME=$TMPDIR ${placeholder "out"}/bin/rabbitmqctl version)"
     if [[ "$out" != "$version" ]]; then
       echo "Rabbitmq should report version $version, but thinks it's version $out" >&2
       exit 1
