From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gitlab-shell: fixup postInstall
Date: Thu, 24 Oct 2024 09:16:05 +0000
Message-ID: <350901.patch.621a1cfeee94@nixpkgs.nixlore.dev>
In-Reply-To: <350901@nixpkgs.nixlore.dev>
References: <350901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350901/commits/621a1cfeee949278862ed145286c4d4ec9357e55
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/gitlab-org/gitlab-shell/-/blob/3c4d8d9cb573b8cd92b039c06cd23fe304fea200/CHANGELOG#L6
---
 nixos/modules/services/misc/gitlab.nix                       | 2 +-
 .../version-management/gitlab/gitlab-shell/default.nix       | 5 +----
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index ecbc087f739f..d86f688392df 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1348,7 +1348,7 @@ in {
           ln -sf ${cableYml} ${cfg.statePath}/config/cable.yml
           ln -sf ${resqueYml} ${cfg.statePath}/config/resque.yml
 
-          ${cfg.packages.gitlab-shell}/bin/gitlab-shell-install
+          ${cfg.packages.gitlab-shell}/support/make_necessary_dirs
 
           ${optionalString cfg.smtp.enable ''
               install -m u=rw ${smtpSettings} ${cfg.statePath}/config/initializers/smtp_settings.rb
diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
index d1acef1c073b..cd6f5dd7e8e5 100644
--- a/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
+++ b/pkgs/applications/version-management/gitlab/gitlab-shell/default.nix
@@ -21,10 +21,7 @@ buildGoModule rec {
   vendorHash = "sha256-wlxHaPstdXjMWV+qHxahAukk/Lc07kq37SlnCU3KO4o=";
 
   postInstall = ''
-    cp -r "$NIX_BUILD_TOP/source"/bin/* $out/bin
-    mv $out/bin/install $out/bin/gitlab-shell-install
-    mv $out/bin/check $out/bin/gitlab-shell-check
-    cp -r "$NIX_BUILD_TOP/source"/{support,VERSION} $out/
+    cp -r {support,VERSION} $out/
   '';
   doCheck = false;
 
