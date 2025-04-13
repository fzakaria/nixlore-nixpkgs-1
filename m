From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests: Fix systemd-shutdown
Date: Sun, 13 Apr 2025 15:58:03 +0000
Message-ID: <398396.patch.afdd737c95e9@nixpkgs.nixlore.dev>
In-Reply-To: <398396@nixpkgs.nixlore.dev>
References: <398396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398396/commits/afdd737c95e9672997280860099fcef960ffa102
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 459ddaec261ae40149601e5bb487bd52936b4e50, stdout of PID 1
and children such as systemd generators and systemd-shutdown scripts
goes to `tty0` instead of `ttyS0`. This is because systemd's stdout is
`/dev/console`, which represents only one tty at a time, as explained
here: https://docs.kernel.org/admin-guide/serial-console.html

The reason PID 1's own output makes it to both consoles is because
it uses kmsg as its log target both before journald has started and
once the `systemd-shutdown` executable takes control. Unlike
`/dev/console`, kmsg output makes it to one console *of each type*,
i.e. one VT and one serial console.
---
 nixos/tests/systemd-shutdown.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-shutdown.nix b/nixos/tests/systemd-shutdown.nix
index 1f072086bdd1..602ead50639e 100644
--- a/nixos/tests/systemd-shutdown.nix
+++ b/nixos/tests/systemd-shutdown.nix
@@ -17,7 +17,7 @@ import ./make-test-python.nix (
       imports = [ ../modules/profiles/minimal.nix ];
       systemd.shutdownRamfs.contents."/etc/systemd/system-shutdown/shutdown-message".source =
         pkgs.writeShellScript "shutdown-message" ''
-          echo "${msg}"
+          echo "${msg}" > /dev/kmsg
         '';
       boot.initrd.systemd.enable = systemdStage1;
     };
