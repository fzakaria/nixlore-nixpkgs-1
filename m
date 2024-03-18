From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] nixos/doc: document mkDefault's defaultPriority
Date: Mon, 18 Mar 2024 18:56:39 +0000
Message-ID: <296979.patch.662f58e2c6db@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/662f58e2c6db0b3ca7812869659e48615e71df53
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/development/option-declarations.section.md    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
index ee4540d0cf6f..e75368e24e2e 100644
--- a/nixos/doc/manual/development/option-declarations.section.md
+++ b/nixos/doc/manual/development/option-declarations.section.md
@@ -50,6 +50,15 @@ The function `mkOption` accepts the following arguments.
     a plain English description in [Nixpkgs-flavored Markdown](
     https://nixos.org/nixpkgs/manual/#sec-contributing-markup) format.
 
+`defaultPriority`
+
+:   The priority applied to the default value when merging. The conventional
+    priorities are available in `lib.modules.priorities`, e.g.
+    `lib.modules.priorities.force` as in `lib.mkForce`. This is most useful to
+    make the values set in `config` merge with the option's default value rather
+    than overriding it by setting `defaultPriority =
+    lib.modules.priorities.baseline;` but any priority may be passed.
+
 `example`
 
 :   An example value that will be shown in the NixOS manual.
