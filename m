From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] timeshift: explain the timeshift-launcher string substitution
Date: Sat, 07 Dec 2024 12:44:08 +0000
Message-ID: <362799.patch.8c5116e6a52a@nixpkgs.nixlore.dev>
In-Reply-To: <362799@nixpkgs.nixlore.dev>
References: <362799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362799/commits/8c5116e6a52a2e6ea878d0ecdee4d5f3be58088f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/timeshift/unwrapped.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index cb62703ab37c..8b26c3ca0f28 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
     substituteInPlace ./src/Utility/IconManager.vala \
       --replace-fail "/usr/share" "$out/share"
 
+    # Substitute app_command to look for the `timeshift-gtk` in the same directory as the executed `timeshift-launcher`.
+    # Substitute the `pkexec ...` as a hack to run a GUI application like Timeshift as root without setting up the corresponding pkexec policy.
     substituteInPlace ./src/timeshift-launcher \
       --replace-fail "app_command='timeshift-gtk'" ${lib.escapeShellArg ''app_command="$(realpath "$(dirname "$0")")/timeshift-gtk"''} \
       --replace-fail ${lib.escapeShellArg ''pkexec ''${app_command}''} ${lib.escapeShellArg ''pkexec env DISPLAY="$DISPLAY" XAUTHORITY="$XAUTHORITY" "''${app_command}"''}
