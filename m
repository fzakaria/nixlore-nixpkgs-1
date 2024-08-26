From: "German Lashevich" <german.lashevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloudflare-dynamic-dns: init at 4.3.0
Date: Mon, 26 Aug 2024 20:20:20 +0000
Message-ID: <337547.patch.c72bd64bb02f@nixpkgs.nixlore.dev>
In-Reply-To: <337547@nixpkgs.nixlore.dev>
References: <337547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337547/commits/c72bd64bb02f17677453fbf4a076235be13c890d
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/cloudflare-dynamic-dns/package.nix     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix

diff --git a/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix b/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
new file mode 100644
index 000000000000..c5723c54ea39
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflare-dynamic-dns/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  cloudflare-dynamic-dns,
+  fetchFromGitHub,
+  testers,
+}:
+buildGoModule rec {
+  pname = "cloudflare-dynamic-dns";
+  version = "4.3.0";
+
+  src = fetchFromGitHub {
+    owner = "zebradil";
+    repo = "cloudflare-dynamic-dns";
+    rev = "refs/tags/${version}";
+    hash = "sha256-3sE4iaSkCAAMJ6FtZgXXkjb0aO73ehluY3WMQlOgxwc=";
+  };
+
+  vendorHash = "sha256-/UaTOCbE8ieCtME6AudbXE5ntCptPFoESYrdn7qK0MU=";
+
+  subPackages = ".";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=nixpkg-${version}"
+    "-X=main.date=1970-01-01"
+  ];
+
+  CGO_ENABLED = 0;
+
+  passthru.tests.version = testers.testVersion { package = cloudflare-dynamic-dns; };
+
+  meta = with lib; {
+    changelog = "https://github.com/Zebradil/cloudflare-dynamic-dns/blob/${version}/CHANGELOG.md";
+    description = "Dynamic DNS client for Cloudflare";
+    homepage = "https://github.com/Zebradil/cloudflare-dynamic-dns";
+    license = licenses.mit;
+    mainProgram = "cloudflare-dynamic-dns";
+    maintainers = [ maintainers.zebradil ];
+  };
+}
