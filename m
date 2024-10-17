From: "John Letey" <john@noble.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unclog: init at v0.7.3
Date: Thu, 17 Oct 2024 07:36:32 +0000
Message-ID: <349227.patch.5f47536c7bc0@nixpkgs.nixlore.dev>
In-Reply-To: <349227@nixpkgs.nixlore.dev>
References: <349227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349227/commits/5f47536c7bc0872ae58e7bbc7f6e22f69ec2ae8c
X-GitHub-Login: johnletey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/un/unclog/package.nix | 40 ++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/un/unclog/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de77658f1e2c..ae33094b262b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10338,6 +10338,12 @@
     githubId = 3208498;
     name = "John Johnstone";
   };
+  johnletey = {
+    email = "j@letey.de";
+    github = "johnletey";
+    githubId = 62398724;
+    name = "John Letey";
+  };
   johnmh = {
     email = "johnmh@openblox.org";
     github = "JohnMH";
diff --git a/pkgs/by-name/un/unclog/package.nix b/pkgs/by-name/un/unclog/package.nix
new file mode 100644
index 000000000000..99860beb1900
--- /dev/null
+++ b/pkgs/by-name/un/unclog/package.nix
@@ -0,0 +1,40 @@
+{
+  darwin,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "unclog";
+  # v0.7.3 is the latest release of Unclog, however Clippy throws an error when
+  # compiling due to the `time` dependency. PR#233 (aa4ca81) resolves this.
+  version = "aa4ca81bd33e6e05bd51075bcd6abbfd0e8eca56";
+
+  src = fetchFromGitHub {
+    owner = "informalsystems";
+    repo = pname;
+    rev = version;
+    hash = "sha256-gF16ay0qbSVR038fm8fQZPFfVPajlTI8VdwM+gfMJP4=";
+  };
+
+  cargoHash = "sha256-ga1jCJiEzlsRMXijdrM25JI4DI1SQAGYKdTA3AHv52c=";
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  meta = {
+    description = "Unclog your changelog";
+    longDescription = ''
+      unclog allows you to build your changelog from a collection of independent
+      files. This helps prevent annoying and unnecessary merge conflicts when
+      collaborating on shared codebases.
+    '';
+    homepage = "https://github.com/informalsystems/unclog";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ johnletey ];
+  };
+}
