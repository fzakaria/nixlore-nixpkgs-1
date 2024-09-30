From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] stdoutisatty: init at 1.0
Date: Mon, 30 Sep 2024 17:40:04 +0000
Message-ID: <345558.patch.e0876755dfde@nixpkgs.nixlore.dev>
In-Reply-To: <345558@nixpkgs.nixlore.dev>
References: <345558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345558/commits/e0876755dfde4720213cfc044c4dcae1a0103a30
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/lilydjwg/stdoutisatty

It is surprisingly difficult to get consistent, colored outputs
in the terminal, especially when commands are piped into a pager.
In fact, there is a whole Arch wiki page on related topics:

- https://wiki.archlinux.org/title/Color_output_in_console#Reading_from_stdin

Among the solutions listed there, `stdoutisatty` is one of the simplest:
it hijacks the `isatty` function call used by most apps to determine
whether `stdout` is an actual terminal, and always returns `1 (true)`.
With this I can simply do:

```bash
stdoutisatty tree | less
cat flake.lock | stdoutisatty jq | less
...
```

and enjoy my colorful outputs, without figuring out whatever
`--color=always` type of flags these cli apps may or may not provide
for colored outputs.
---
 pkgs/by-name/st/stdoutisatty/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/st/stdoutisatty/package.nix

diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
new file mode 100644
index 000000000000..3b2a7eaff7c2
--- /dev/null
+++ b/pkgs/by-name/st/stdoutisatty/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  makeBinaryWrapper,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stdoutisatty";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "lilydjwg";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    hash = "sha256-NyVn9cxx0rY1ridNDTqe0pzcVhdLVaPCKT4hoQkQzRs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeBinaryWrapper
+  ];
+
+  preFixup = ''
+    # necessary for dynamic loading of `lib/libstdoutisatty.so` at runtime
+    wrapProgram $out/bin/${finalAttrs.pname} \
+      --prefix LD_LIBRARY_PATH : "$out/lib"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Make programs think their stdout is a tty / terminal";
+    longDescription = ''
+      `stdoutisatty command` makes `command` think their stdout is a terminal,
+      even if it is actually being piped into another program (e.g. `less`).
+      This is most useful for preserving user-friendly, colored outputs.
+
+      For example, `stdoutisatty ls --color=auto | less` will always show
+      colored output, despite being piped into a pager.
+    '';
+    homepage = "https://github.com/lilydjwg/stdoutisatty";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ bryango ];
+    mainProgram = finalAttrs.pname;
+    platforms = lib.platforms.linux;
+  };
+})
