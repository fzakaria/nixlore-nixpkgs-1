From: "jayay" <meine-adresse@live.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gprbuild: add compiler configuration for aarch64-unknown-linux-gnu
Date: Fri, 28 Mar 2025 19:53:37 +0000
Message-ID: <394093.patch.9c954c604fe6@nixpkgs.nixlore.dev>
In-Reply-To: <394093@nixpkgs.nixlore.dev>
References: <394093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394093/commits/9c954c604fe66acbb1b3f8f435514bff66e6bd7e
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes gprbuild to find `ar`, `cr` and `nm` for native aarch64-linux
compilation of Ada projects.
---
 .../ada-modules/gprbuild/nixpkgs-gnat.xml     | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/development/ada-modules/gprbuild/nixpkgs-gnat.xml b/pkgs/development/ada-modules/gprbuild/nixpkgs-gnat.xml
index ead88dc365c1..b7e5d180dc5a 100644
--- a/pkgs/development/ada-modules/gprbuild/nixpkgs-gnat.xml
+++ b/pkgs/development/ada-modules/gprbuild/nixpkgs-gnat.xml
@@ -53,4 +53,37 @@
       <grep regexp="[^\r\n]+"></grep>
     </target>
   </compiler_description>
+  <configuration>
+    <!-- aarch64-linux - native compiler. -->
+    <targets>
+      <target name="^aarch64-unknown-linux-gnu$" />
+    </targets>
+    <hosts>
+      <host name="^aarch64-unknown-linux-gnu$" />
+    </hosts>
+    <config>
+   for Archive_Builder  use ("ar", "cr");
+   for Archive_Builder_Append_Option use ("q");
+   for Archive_Indexer  use ("ranlib");
+   for Archive_Suffix   use ".a";
+    </config>
+  </configuration>
+  <configuration>
+    <!-- aarch64-linux - native compiler. -->
+    <targets>
+      <target name="^aarch64-unknown-linux-gnu$" />
+    </targets>
+    <hosts>
+      <host name="^aarch64-unknown-linux-gnu$" />
+    </hosts>
+    <config>
+   for Object_Lister use ("nm", "-g");
+   for Object_Lister_Matcher use " [TDRBSG] (.*)";
+
+   package Linker is
+      for Export_File_Format use "GNU";
+      for Export_File_Switch use "-Wl,--version-script=";
+   end Linker;
+    </config>
+  </configuration>
 </gprconfig>
