From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/tools: add info about templates in nixos-generate-config manpage
Date: Tue, 16 Jul 2024 20:50:21 +0000
Message-ID: <327740.patch.99f422679e0c@nixpkgs.nixlore.dev>
In-Reply-To: <327740@nixpkgs.nixlore.dev>
References: <327740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327740/commits/99f422679e0ce98686e315058e6a7aa2debd6027
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/manpages/nixos-generate-config.8    | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/manpages/nixos-generate-config.8 b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
index 1b95599e156a..6e35959ff119 100644
--- a/nixos/modules/installer/tools/manpages/nixos-generate-config.8
+++ b/nixos/modules/installer/tools/manpages/nixos-generate-config.8
@@ -79,6 +79,19 @@ Don't generate
 or
 .Pa hardware-configuration.nix
 and print the hardware configuration to stdout only.
+.
+.It Fl -show-templates
+Shows list of templates available for generation, and their aliases.
+.
+.It Fl -template Ar template
+Uses given
+.Ar template
+for additinal files when generating configuration. Template will not be applied,
+when there are files present other than
+.Pa configuration.nix
+and
+.Pa hardware-configuration.nix Ns
+\&.
 .El
 .
 .
@@ -144,6 +157,13 @@ imports = [ ./hardware-configuration.nix ];
 .Ed
 .
 .Pp
+Using templates, you can generate a default.nix with attribute set of NixOS
+configuration, or a basic flake, by running one of:
+.Bd -literal -offset indent
+$ nixos-generate-config --template by-attribute
+$ nixos-generate-config --template flake
+.Ed
+.Pp
 After installation, if your hardware configuration changes, you can run:
 .Bd -literal -offset indent
 $ nixos-generate-config
@@ -154,7 +174,7 @@ to update
 .Pa /etc/nixos/hardware-configuration.nix Ns
 \&. Your
 .Pa /etc/nixos/configuration.nix
-will
+and other files will
 .Em not
 be overwritten.
 .
