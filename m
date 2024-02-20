From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: fix krisp module
Date: Tue, 20 Feb 2024 00:34:22 +0000
Message-ID: <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
In-Reply-To: <290077@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077/commits/f8d61c37dbf2a77c53da3c2dcc594eebd2ee133f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/fix-krisp.py   | 114 ++++++++++++++++++
 .../instant-messengers/discord/linux.nix      |  15 ++-
 2 files changed, 128 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/discord/fix-krisp.py

diff --git a/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py b/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py
new file mode 100644
index 000000000000..419be90b163f
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py
@@ -0,0 +1,114 @@
+#!@pythonInterpreter@
+# slightly modefied version from the script created by @sersorrel
+# https://github.com/sersorrel/sys/blob/main/hm/discord/krisp-patcher.py
+"""
+This fixes the krisp module not loading.
+"""
+
+
+import subprocess
+import re
+import signal
+import os
+import shutil
+import sys
+
+from pathlib import Path
+from elftools.elf.elffile import ELFFile
+from capstone import *
+from capstone.x86 import *
+
+def getKrisp():
+    process = subprocess.Popen(sys.argv[1], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, shell=False, universal_newlines=True, preexec_fn=os.setsid)
+    print("[Nix] Leting Discord download Krisp")
+    try:
+        for line in iter(process.stdout.readline, ''):
+            print(line, end='')
+            if re.search("installed-module discord_krisp", line):
+                os.killpg(os.getpgid(process.pid), signal.SIGTERM)
+                print("[Nix] Finished downloading Krisp")
+                break
+    finally:
+        process.wait()
+        process.stdout.close()
+
+
+XDG_CONFIG_HOME = os.environ.get("XDG_CONFIG_HOME") or os.path.join(
+    os.path.expanduser("~"), ".config"
+)
+
+executable = f"{XDG_CONFIG_HOME}/@configDirName@/@version@/modules/discord_krisp/discord_krisp.node"
+
+if (not os.path.exists(Path(executable))):
+    print("[Nix] Krisp not found")
+    getKrisp()
+
+elf = ELFFile(open(executable, "rb"))
+symtab = elf.get_section_by_name('.symtab')
+
+krisp_initialize_address = symtab.get_symbol_by_name("_ZN7discord15KrispInitializeEv")[0].entry.st_value
+isSignedByDiscord_address = symtab.get_symbol_by_name("_ZN7discord4util17IsSignedByDiscordERKNSt2Cr12basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE")[0].entry.st_value
+
+text = elf.get_section_by_name('.text')
+text_start = text['sh_addr']
+text_start_file = text['sh_offset']
+# This seems to always be zero (.text starts at the right offset in the file). Do it just in case?
+address_to_file = text_start_file - text_start
+
+# Done with the ELF now.
+# elf.close()
+
+krisp_initialize_offset = krisp_initialize_address - address_to_file
+isSignedByDiscord_offset = krisp_initialize_address - address_to_file
+
+f = open(executable, "rb")
+f.seek(krisp_initialize_offset)
+krisp_initialize = f.read(64)
+f.close()
+
+# States
+found_issigned_by_discord_call = False
+found_issigned_by_discord_test = False
+found_issigned_by_discord_je = False
+found_already_patched = False
+je_location = None
+
+# We are looking for a call to IsSignedByDiscord, followed by a test, followed by a je.
+# Then we patch the je into a two byte nop.
+
+md = Cs(CS_ARCH_X86, CS_MODE_64)
+md.detail = True
+for i in md.disasm(krisp_initialize, krisp_initialize_address):
+    if i.id == X86_INS_CALL:
+        if i.operands[0].type == X86_OP_IMM:
+            if i.operands[0].imm == isSignedByDiscord_address:
+                found_issigned_by_discord_call = True
+
+    if i.id == X86_INS_TEST:
+        if found_issigned_by_discord_call:
+            found_issigned_by_discord_test = True
+
+    if i.id == X86_INS_JE:
+        if found_issigned_by_discord_test:
+            found_issigned_by_discord_je = True
+            je_location = i.address
+            break
+
+    if i.id == X86_INS_NOP:
+        if found_issigned_by_discord_test:
+            found_already_patched = True
+            break
+
+if je_location:
+    print(f"[Nix] Found patch location: 0x{je_location:x}")
+
+    shutil.copyfile(executable, executable + ".orig")
+    f = open(executable, 'rb+')
+    f.seek(je_location - address_to_file)
+    f.write(b'\x66\x90')  # Two byte NOP
+    f.close()
+else:
+    if found_already_patched:
+        print("[Nix] Couldn't find patch location - already patched.")
+    else:
+        print("[Nix] Couldn't find patch location - review manually. Sorry.")
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 1d7a64b892a0..04c625bca2c0 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -25,6 +25,18 @@ let
     substituteAllInPlace $out/bin/disable-breaking-updates.py
     chmod +x $out/bin/disable-breaking-updates.py
   '';
+  fixKrisp = runCommand "fix-krisp.py"
+    {
+      pythonInterpreter = lib.getExe (python3.withPackages(ps: with ps; [ pyelftools capstone ]));
+      configDirName = lib.toLower binaryName;
+      version = version;
+      meta.mainProgram = "fix-krisp.py";
+    } ''
+    mkdir -p $out/bin
+    cp ${./fix-krisp.py} $out/bin/fix-krisp.py
+    substituteAllInPlace $out/bin/fix-krisp.py
+    chmod +x $out/bin/fix-krisp.py
+  '';
 in
 
 stdenv.mkDerivation rec {
@@ -109,7 +121,8 @@ stdenv.mkDerivation rec {
         ${lib.strings.optionalString withTTS "--add-flags \"--enable-speech-dispatcher\""} \
         --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
         --prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/${binaryName} \
-        --run "${lib.getExe disableBreakingUpdates}"
+        --run "${lib.getExe disableBreakingUpdates}" \
+        --run "${lib.getExe fixKrisp} $out/opt/${binaryName}/.${binaryName}-wrapped"
 
     ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
     # Without || true the install would fail on case-insensitive filesystems
