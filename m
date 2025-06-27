From: "Maiko Tan" <maiko.tan.coding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-signoff: init at 0.2.1
Date: Fri, 27 Jun 2025 06:25:01 +0000
Message-ID: <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
In-Reply-To: <420446@nixpkgs.nixlore.dev>
References: <420446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420446/commits/0619df716ed738e1818532bc6fd74c701a92f572
X-GitHub-Login: MaikoTan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/gh/gh-signoff/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-signoff/package.nix

diff --git a/pkgs/by-name/gh/gh-signoff/package.nix b/pkgs/by-name/gh/gh-signoff/package.nix
new file mode 100644
index 000000000000..51dbcb45377a
--- /dev/null
+++ b/pkgs/by-name/gh/gh-signoff/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+
+  bash,
+  gh,
+  git,
+  jq,
+
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gh-signoff";
+  version = "0.2.1"; # version is in the script
+
+  src = fetchFromGitHub {
+    owner = "basecamp";
+    repo = "gh-signoff";
+    rev = "24f274070c9dfbb3916347dbf6f9d38d4fb64eca"; # Repo didn't have a valid Git tag for specific version
+    hash = "sha256-jqRbh4To6uHoohkNZrzgmGWOBp/Mahmjm5NwXjmshhM=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [ bash ];
+
+  strictDeps = true;
+
+  runtimeDeps = [
+    gh
+    git
+    jq
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D -m755 "gh-signoff" "$out/bin/gh-signoff"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/gh-signoff" \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.runtimeDeps}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GitHub CLI extension for local CI to sign off on your own work";
+    homepage = "https://github.com/basecamp/gh-signoff";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ maikotan ];
+    mainProgram = "gh-signoff";
+    inherit (gh.meta) platforms;
+  };
+})
