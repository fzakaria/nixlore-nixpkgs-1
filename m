From: "Pete Dietl" <petedietl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add build-support/elf-utils
Date: Thu, 21 Nov 2024 09:05:36 +0000
Message-ID: <357834.patch.0cb201842c7c@nixpkgs.nixlore.dev>
In-Reply-To: <357834@nixpkgs.nixlore.dev>
References: <357834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357834/commits/0cb201842c7c78ee2da00dcd6a498c676e87d8bd
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/elf-utils/default.nix      |   8 ++
 pkgs/build-support/elf-utils/src/isELF.c      |  27 +++++
 pkgs/build-support/elf-utils/src/meson.build  |   4 +
 .../elf-utils/src/shouldRunPatchelf.c         | 102 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 142 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/elf-utils/default.nix
 create mode 100644 pkgs/build-support/elf-utils/src/isELF.c
 create mode 100644 pkgs/build-support/elf-utils/src/meson.build
 create mode 100644 pkgs/build-support/elf-utils/src/shouldRunPatchelf.c

diff --git a/pkgs/build-support/elf-utils/default.nix b/pkgs/build-support/elf-utils/default.nix
new file mode 100644
index 000000000000..2079d9a49fdc
--- /dev/null
+++ b/pkgs/build-support/elf-utils/default.nix
@@ -0,0 +1,8 @@
+{ stdenv, meson, ninja }:
+
+stdenv.mkDerivation {
+  name = "build-support-elf-utils";
+  src = ./src;
+
+  nativeBuildInputs = [ meson ninja ];
+}
diff --git a/pkgs/build-support/elf-utils/src/isELF.c b/pkgs/build-support/elf-utils/src/isELF.c
new file mode 100644
index 000000000000..3196bda85bb5
--- /dev/null
+++ b/pkgs/build-support/elf-utils/src/isELF.c
@@ -0,0 +1,27 @@
+#include <elf.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+int main(int argc, char **argv)
+{
+  if (argc != 2) {
+    fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
+    return EXIT_FAILURE;
+  }
+
+  FILE *file = fopen(argv[1], "rb");
+  if (!file) {
+    perror("Failed to open file");
+    return EXIT_FAILURE;
+  }
+
+  // Read ELF magic ID
+  char magic[sizeof ELFMAG] = {0};
+  // -1 for null terminator
+  fread(magic, 1, sizeof magic - 1, file);
+  // Ensure null termination
+  magic[sizeof magic - 1] = '\0';
+
+  return strcmp(magic, ELFMAG) ? EXIT_FAILURE : EXIT_SUCCESS;
+}
diff --git a/pkgs/build-support/elf-utils/src/meson.build b/pkgs/build-support/elf-utils/src/meson.build
new file mode 100644
index 000000000000..6bfef4c4fc9b
--- /dev/null
+++ b/pkgs/build-support/elf-utils/src/meson.build
@@ -0,0 +1,4 @@
+project('build-support-elf-utils', 'c')
+
+executable('isELF', 'isELF.c', install: true)
+executable('shouldRunPatchelf', 'shouldRunPatchelf.c', install: true)
diff --git a/pkgs/build-support/elf-utils/src/shouldRunPatchelf.c b/pkgs/build-support/elf-utils/src/shouldRunPatchelf.c
new file mode 100644
index 000000000000..08b560511c57
--- /dev/null
+++ b/pkgs/build-support/elf-utils/src/shouldRunPatchelf.c
@@ -0,0 +1,102 @@
+#include <elf.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+typedef enum {
+  ShouldRunPatchelf_Yes = 0,
+  ShouldRunPatchelf_No,
+} ShouldRunPatchelf_t;
+
+ShouldRunPatchelf_t check_elf_type_32(FILE *file, int is_little_endian)
+{
+  Elf32_Ehdr elf_header;
+
+  // Read the ELF header
+  fseek(file, 0, SEEK_SET);
+  if (fread(&elf_header, 1, sizeof(Elf32_Ehdr), file) != sizeof(Elf32_Ehdr)) {
+    perror("Failed to read ELF header (32-bit)");
+    return ShouldRunPatchelf_No;
+  }
+
+  // Adjust for endianness if needed
+  if (!is_little_endian) {
+    elf_header.e_type = __builtin_bswap16(elf_header.e_type);
+  }
+
+  // Check the type
+  switch (elf_header.e_type) {
+    case ET_EXEC:
+    case ET_DYN:
+      return ShouldRunPatchelf_Yes;
+    default:
+      return ShouldRunPatchelf_No;
+  }
+}
+
+ShouldRunPatchelf_t check_elf_type_64(FILE *file, int is_little_endian)
+{
+  Elf64_Ehdr elf_header;
+
+  // Read the ELF header
+  fseek(file, 0, SEEK_SET);
+  if (fread(&elf_header, 1, sizeof(Elf64_Ehdr), file) != sizeof(Elf64_Ehdr)) {
+    perror("Failed to read ELF header (64-bit)");
+    return ShouldRunPatchelf_No;
+  }
+
+  // Adjust for endianness if needed
+  if (!is_little_endian) {
+    elf_header.e_type = __builtin_bswap16(elf_header.e_type);
+  }
+
+  // Check the type
+  switch (elf_header.e_type) {
+    case ET_EXEC:
+    case ET_DYN:
+      return ShouldRunPatchelf_Yes;
+    default:
+      return ShouldRunPatchelf_No;
+  }
+}
+
+int main(int argc, char **argv)
+{
+  if (argc != 2) {
+    fprintf(stderr, "Usage: %s <filename>\n", argv[0]);
+    return EXIT_FAILURE;
+  }
+
+  FILE *file = fopen(argv[1], "rb");
+  if (!file) {
+    perror("Failed to open file");
+    return EXIT_FAILURE;
+  }
+
+  // Read the ELF identification
+  unsigned char e_ident[EI_NIDENT];
+  if (fread(e_ident, 1, EI_NIDENT, file) != EI_NIDENT) {
+    return EXIT_FAILURE;
+  }
+
+  // Check the ELF magic number
+  if (memcmp(e_ident, ELFMAG, SELFMAG) != 0) {
+    fclose(file);
+    return EXIT_FAILURE;
+  }
+
+  // Determine the ELF class (32-bit or 64-bit)
+  int is_64_bit = (e_ident[EI_CLASS] == ELFCLASS64);
+  int is_32_bit = (e_ident[EI_CLASS] == ELFCLASS32);
+  int is_little_endian = (e_ident[EI_DATA] == ELFDATA2LSB);
+
+  if (is_64_bit) {
+    return check_elf_type_64(file, is_little_endian) == ShouldRunPatchelf_Yes ? EXIT_SUCCESS : EXIT_FAILURE;
+  } else if (is_32_bit) {
+    return check_elf_type_32(file, is_little_endian) == ShouldRunPatchelf_Yes ? EXIT_SUCCESS : EXIT_FAILURE;
+  } else {
+    printf("Unknown ELF class.\n");
+    return EXIT_FAILURE;
+  }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b6a0bee6a3b..03afd99c4e91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -264,7 +264,7 @@ with pkgs;
 
   buildFHSEnv = buildFHSEnvBubblewrap;
   buildFHSEnvChroot = callPackage ../build-support/build-fhsenv-chroot { }; # Deprecated; use buildFHSEnv/buildFHSEnvBubblewrap
-  buildFHSEnvBubblewrap = callPackage ../build-support/build-fhsenv-bubblewrap { };
+  buildSupportElfUtils = callPackage ../build-support/elf-utils { };
 
   cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
 
