From: "daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexido: init at 1.4.2
Date: Tue, 21 May 2024 18:39:19 +0000
Message-ID: <313454.patch.ddebc0fb7741@nixpkgs.nixlore.dev>
In-Reply-To: <313454@nixpkgs.nixlore.dev>
References: <313454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313454/commits/ddebc0fb774107a7bdfa1bc66e1aa6442532fcd9
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexido/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/le/lexido/package.nix

diff --git a/pkgs/by-name/le/lexido/package.nix b/pkgs/by-name/le/lexido/package.nix
new file mode 100644
index 000000000000..defa4c691693
--- /dev/null
+++ b/pkgs/by-name/le/lexido/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "lexido";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "micr0-dev";
+    repo = "lexido";
+    rev = "v${version}";
+    hash = "sha256-nc6UvW16MmLsKt0oSb9nG64N7J3+5CveSwPnGOezhGY=";
+  };
+
+  vendorHash = "sha256-h3ws9k7W4nNyS1WvZP29NJfJsBOe0D47ykd41C96Xi4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    description = "A terminal assistant, powered by Generative AI";
+    homepage = "https://github.com/micr0-dev/lexido";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ daru-san ];
+    mainProgram = "lexido";
+  };
+}
