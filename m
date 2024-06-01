From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aporia: init at 0.1
Date: Sat, 01 Jun 2024 07:26:32 +0000
Message-ID: <316347.patch.3388665f02d2@nixpkgs.nixlore.dev>
In-Reply-To: <316347@nixpkgs.nixlore.dev>
References: <316347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316347/commits/3388665f02d213c370f681e0ca8582c17f20535c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aporia/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ap/aporia/package.nix

diff --git a/pkgs/by-name/ap/aporia/package.nix b/pkgs/by-name/ap/aporia/package.nix
new file mode 100644
index 000000000000..ad0264c66c70
--- /dev/null
+++ b/pkgs/by-name/ap/aporia/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch2,
+  linux-pam,
+  bash,
+  util-linux,
+  makeWrapper,
+  xorg,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "aporia";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Lunarmagpie";
+    repo = "aporia";
+    tag = finalAttrs.version;
+    hash = "sha256-n6xqcn1ZZNlV5hthZQSg5yJCOFaeVuuLFo/U+E0TihA=";
+  };
+
+  vendorHash = "sha256-OG14/f707RRNZqDtGPPnphP9kXP4abGaBfNvlPsC0pk=";
+
+  prePatch = ''
+    patchShebangs .;
+
+    substituteInPlace constants/constants.go \
+      --replace-fail "/etc/aporia/.scripts" "${placeholder "out"}/scripts" \
+      --replace-fail "/etc/pam.d" "${placeholder "out"}/etc/pam.d" \
+      --replace-fail "/bin/bash" "${lib.getExe bash}"
+
+    substituteInPlace extra/startx.sh \
+      --replace-fail "/usr/bin/mcookie" "${util-linux}/bin/mcookie" \
+      --replace-fail "/usr/bin/X" "${xorg.xorgserver}/bin/X"
+  '';
+
+  patches = [
+    # fix build error
+    (fetchpatch2 {
+      url = "https://github.com/zunda-arrow/aporia/commit/76444c7ec6db0ed774e9b70bf30580d06b4c179b.patch?full_index=1";
+      hash = "sha256-J827TDodF26PBpNog7/ztfsCY/nUJMbHWU7tPrD+IdY=";
+    })
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ linux-pam ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    install -Dm 755 $GOPATH/bin/aporia $out/bin/aporia
+    install -Dm 755 extra/xsetup.sh $out/scripts/xsetup.sh
+    install -Dm 755 extra/startx.sh $out/scripts/startx.sh
+    wrapProgram $out/scripts/startx.sh \
+      --prefix PATH : ${lib.makeBinPath [ xorg.xinit ]}
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Login manager that displays ascii art";
+    license = lib.licenses.wtfpl;
+    homepage = "https://github.com/Lunarmagpie/aporia";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
