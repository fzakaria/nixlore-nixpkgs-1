From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rabbitmq-server: Fix building on Darwin
Date: Sun, 05 Jan 2025 03:01:10 +0000
Message-ID: <371045.patch.1ebba6131b45@nixpkgs.nixlore.dev>
In-Reply-To: <371045@nixpkgs.nixlore.dev>
References: <371045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371045/commits/1ebba6131b4558087d93eb5004003d8082c1b4b4
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, settin HOME=/build before calling rabbitmqctl doesn't work:
it produces an error while trying to create a file in /build because the
/build directory doesn't exist. It also doesn't work when building using
"nix develop". So, we set HOME=$TMPDIR instead which does work in those
cases.
---
 pkgs/by-name/ra/rabbitmq-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index 6791f7920f17..6add0b23bf8a 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
-    out="$(env - LANG=C.utf8 HOME=/build ${placeholder "out"}/bin/rabbitmqctl version)"
+    out="$(env - LANG=C.utf8 HOME=$TMPDIR ${placeholder "out"}/bin/rabbitmqctl version)"
     if [[ "$out" != "$version" ]]; then
       echo "Rabbitmq should report version $version, but thinks it's version $out" >&2
       exit 1
