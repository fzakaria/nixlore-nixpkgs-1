From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gcc: build aarch64 crt files with BTI
Date: Sun, 11 Aug 2024 11:30:56 +0000
Message-ID: <333895.patch.7e1d4d75333b@nixpkgs.nixlore.dev>
In-Reply-To: <333895@nixpkgs.nixlore.dev>
References: <333895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333895/commits/7e1d4d75333b8aa1eb34e95b114bfe30eff22a5a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/aarch64-crtstuff-cflags-bti.patch  | 18 ++++++++++++++++++
 .../compilers/gcc/patches/default.nix          |  1 +
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/patches/aarch64-crtstuff-cflags-bti.patch

diff --git a/pkgs/development/compilers/gcc/patches/aarch64-crtstuff-cflags-bti.patch b/pkgs/development/compilers/gcc/patches/aarch64-crtstuff-cflags-bti.patch
new file mode 100644
index 000000000000..64f227ed918d
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/aarch64-crtstuff-cflags-bti.patch
@@ -0,0 +1,18 @@
+Ensure crtbegin, crtend et al are built with BTI on aarch64. Otherwise
+no executables using these files will be granted the BTI ELF note.
+
+gcc has built-in provisions to do the equivalent for intel's CET/IBT on x86_64
+
+diff --git a/libgcc/config/aarch64/t-aarch64 b/libgcc/config/aarch64/t-aarch64
+index b70e7b94edd..763af47777e 100644
+--- a/libgcc/config/aarch64/t-aarch64
++++ b/libgcc/config/aarch64/t-aarch64
+@@ -18,6 +18,8 @@
+ # along with GCC; see the file COPYING3.  If not see
+ # <http://www.gnu.org/licenses/>.
+ 
++CRTSTUFF_T_CFLAGS += -mbranch-protection=bti
++
+ LIB2ADD += $(srcdir)/config/aarch64/sync-cache.c
+ LIB2ADD += $(srcdir)/config/aarch64/cpuinfo.c
+ 
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 7e16ac0003ea..80342e2d8897 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -77,6 +77,7 @@ in
 ++ optional langFortran (if atLeast12 then ./gcc-12-gfortran-driving.patch else ./gfortran-driving.patch)
 ++ optional atLeast7 ./ppc-musl.patch
 ++ optional (atLeast9 && langD) ./libphobos.patch
+++ optional atLeast9 ./aarch64-crtstuff-cflags-bti.patch
 
 
 
