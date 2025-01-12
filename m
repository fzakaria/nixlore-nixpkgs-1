From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: Apply patch to fix compile error with clang 19.5
Date: Sun, 12 Jan 2025 17:07:18 +0000
Message-ID: <373205.r2545476272@nixpkgs.nixlore.dev>
In-Reply-To: <373205@nixpkgs.nixlore.dev>
References: <373205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373205#pullrequestreview-2545476272
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

should try not to pin -- not much uses llvm17 and it is broken on aarch64-linux currently and hopefully will be dropped in the near future.

newer llvms will detect broken code in dead code which appears what is happening here. the solution is just to delete the function as it is not used or to fix the code.

remove unused broken code
```diff
diff --git a/src/Kernel/Containers/hashtree.cpp b/src/Kernel/Containers/hashtree.cpp
index 300b175..2744d75 100644
--- a/src/Kernel/Containers/hashtree.cpp
+++ b/src/Kernel/Containers/hashtree.cpp
@@ -92,12 +92,6 @@ hashtree<K,V>::operator-> (void) {
   return rep;
 }
 
-template<class K, class V> inline hashtree<K,V> 
-hashtree<K,V>::operator[] (K key) {
-  if (*this->contains (key)) return *this->children (key);
-  else FAILED ("read-access to non-existent node requested");
-}
-  
 template<class K, class V> inline hashtree<K,V> 
 hashtree<K,V>::operator() (K key) {
   realize ();

```
alternatively, can fix the code though given it was previously broken there are no paths which use this and is therefore untested

fix broken function
```diff
diff --git a/src/Kernel/Containers/hashtree.cpp b/src/Kernel/Containers/hashtree.cpp
index 300b175..a36ffb4 100644
--- a/src/Kernel/Containers/hashtree.cpp
+++ b/src/Kernel/Containers/hashtree.cpp
@@ -94,7 +94,7 @@ hashtree<K,V>::operator-> (void) {
 
 template<class K, class V> inline hashtree<K,V> 
 hashtree<K,V>::operator[] (K key) {
-  if (*this->contains (key)) return *this->children (key);
+  if ((*this)->contains (key)) return (*this)->children (key);
   else FAILED ("read-access to non-existent node requested");
 }
   

```
fix texmacs package
```diff
diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
index 329c0f5a8893..4d5441d2a257 100644
--- a/pkgs/applications/editors/texmacs/default.nix
+++ b/pkgs/applications/editors/texmacs/default.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation {
     hash = "sha256-h6aSLuDdrAtVzOnNVPqMEWX9WLDHtkCjPy9JXWnBgYY=";
   };
 
+  patches = [
+    ./no-contains.diff
+  ];
+
   postPatch =
     common.postPatch
     + ''
diff --git a/pkgs/applications/editors/texmacs/no-contains.diff b/pkgs/applications/editors/texmacs/no-contains.diff
new file mode 100644
index 000000000000..0ee7e3dd3fab
--- /dev/null
+++ b/pkgs/applications/editors/texmacs/no-contains.diff
@@ -0,0 +1,17 @@
+diff --git a/src/Kernel/Containers/hashtree.cpp b/src/Kernel/Containers/hashtree.cpp
+index 300b175..2744d75 100644
+--- a/src/Kernel/Containers/hashtree.cpp
++++ b/src/Kernel/Containers/hashtree.cpp
+@@ -92,12 +92,6 @@ hashtree<K,V>::operator-> (void) {
+   return rep;
+ }
+ 
+-template<class K, class V> inline hashtree<K,V> 
+-hashtree<K,V>::operator[] (K key) {
+-  if (*this->contains (key)) return *this->children (key);
+-  else FAILED ("read-access to non-existent node requested");
+-}
+-  
+ template<class K, class V> inline hashtree<K,V> 
+ hashtree<K,V>::operator() (K key) {
+   realize ();

```
