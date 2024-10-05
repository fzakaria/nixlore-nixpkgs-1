From: "Amir Yalon" <git@please.nospammail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-modules/gem-config: Add support for rjb, ruby-magic, webp-ffi
Date: Sat, 05 Oct 2024 06:49:02 +0000
Message-ID: <346618.patch.18a5b0e765bf@nixpkgs.nixlore.dev>
In-Reply-To: <346618@nixpkgs.nixlore.dev>
References: <346618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346618/commits/18a5b0e765bf6c870089801ce86301df62e85f87
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/gem-config/default.nix       | 26 ++++++++++
 .../gem-config/rjb-set-java-home.patch        | 52 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/ruby-modules/gem-config/rjb-set-java-home.patch

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index eb55255191cf..47b394dfe916 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -27,6 +27,8 @@
 , bison, flex, pango, python3, patchelf, binutils, freetds, wrapGAppsHook3, atk
 , bundler, libsass, dart-sass, libexif, libselinux, libsepol, shared-mime-info, libthai, libdatrie
 , CoreServices, DarwinTools, cctools, libtool, discount, exiv2, libepoxy, libxkbcommon, libmaxminddb, libyaml
+, substituteAll, jdk
+, libjpeg, libpng, libtiff, libwebp
 , cargo, rustc, rustPlatform
 , autoSignDarwinBinariesHook
 }@args:
@@ -734,6 +736,17 @@ in
     meta.mainProgram = "restclient";
   };
 
+  rjb = attrs: {
+    dontBuild = false;
+    buildInputs = [ jdk ];
+    patches = [
+      (substituteAll {
+        src = ./rjb-set-java-home.patch;
+        javaHome = jdk.home;
+      })
+    ];
+  };
+
   rmagick = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ imagemagick which ];
@@ -764,6 +777,15 @@ in
     buildInputs = [ lxc ];
   };
 
+  ruby-magic = attrs: {
+    buildInputs = [ file ];
+    buildFlags = [
+      "--use-system-libraries"
+      "--with-magic-include=${file.dev}/include"
+      "--with-magic-lib=${file.out}/lib"
+    ];
+  };
+
   ruby-terminfo = attrs: {
     buildInputs = [ ncurses ];
     buildFlags = [
@@ -897,6 +919,10 @@ in
     buildInputs = [ which libossp_uuid ];
   };
 
+  webp-ffi = attrs: {
+    buildInputs = [ libjpeg libpng libtiff libwebp ];
+  };
+
   whois = attrs: {
     meta.mainProgram = "whoisrb";
   };
diff --git a/pkgs/development/ruby-modules/gem-config/rjb-set-java-home.patch b/pkgs/development/ruby-modules/gem-config/rjb-set-java-home.patch
new file mode 100644
index 000000000000..c678a5f22b10
--- /dev/null
+++ b/pkgs/development/ruby-modules/gem-config/rjb-set-java-home.patch
@@ -0,0 +1,52 @@
+diff --git a/ext/extconf.rb b/ext/extconf.rb
+index a660d25..1cc6813 100644
+--- a/ext/extconf.rb
++++ b/ext/extconf.rb
+@@ -29,7 +29,7 @@ class Path
+ 
+ end
+ 
+-javahome = ENV['JAVA_HOME']
++javahome = "@javaHome@"
+ if javahome.nil? && RUBY_PLATFORM =~ /darwin/
+   javahome = `/usr/libexec/java_home`.strip
+ end
+diff --git a/ext/load.c b/ext/load.c
+index ce678c7..50cd81f 100644
+--- a/ext/load.c
++++ b/ext/load.c
+@@ -103,6 +103,8 @@
+  #define GETDEFAULTJVMINITARGS "JNI_GetDefaultJavaVMInitArgs"
+ #endif
+ 
++# define DEFAULT_HOME "@javaHome@"
++
+ typedef int (JNICALL *GETDEFAULTJAVAVMINITARGS)(void*);
+ typedef int (JNICALL *CREATEJAVAVM)(JavaVM**, JNIEnv**, void*);
+ 
+@@ -238,11 +240,7 @@ static int load_jvm(const char* jvmtype)
+ #endif
+     if (!jh)
+     {
+-        if (RTEST(ruby_verbose))
+-        {
+-            fprintf(stderr, "no JAVA_HOME environment\n");
+-        }
+-        return 0;
++        jh = DEFAULT_HOME;
+     }
+ #if defined(_WIN32)
+     if (*jh == '"' && *(jh + strlen(jh) - 1) == '"')
+diff --git a/lib/rjb.rb b/lib/rjb.rb
+index dcfb320..9d0fd17 100644
+--- a/lib/rjb.rb
++++ b/lib/rjb.rb
+@@ -37,7 +37,7 @@ module RjbConf
+   if /darwin/ =~ RUBY_PLATFORM
+     if ENV['JVM_LIB'].nil? || ENV['JVM_LIB'] == ''
+       if ENV['JAVA_HOME'].nil? || ENV['JAVA_HOME'] == ''
+-        jvms = Dir.glob("#{`/usr/libexec/java_home`.strip}/**/libjvm.dylib")
++        jvms = Dir.glob("@javaHome@/**/libjvm.dylib")
+       else
+         jvms = Dir.glob("#{ENV['JAVA_HOME']}/**/libjvm.dylib")
+       end
