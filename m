From: "Malte Neuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ollama-webui: init at 0.0.0-unstable-2023-12-22
Date: Tue, 19 Dec 2023 16:38:56 +0000
Message-ID: <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448/commits/1fa595ae855b6261228f777e3d1d0ee7f4723474
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make open-source large langue models (LLM) accessible there are
projects like Ollama that make it almost trivial to download and
run them locally on a consumer computer. We already have Ollama in
Nixpkgs, but that can only be run conveniently in a terminal
(and doesn't store previous chats). What's missing is a web UI,
e.g. Ollama-WebUI that mimics ChatGPT's frontend and integrates nicely
with Ollama.
---
 maintainers/maintainer-list.nix          |  5 ++
 pkgs/tools/misc/ollama-webui/default.nix | 62 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/tools/misc/ollama-webui/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 31320d5eb44e..14f9d1a91b12 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11273,6 +11273,11 @@
     githubId = 1780588;
     name = "Malte Poll";
   };
+  malteneuss = {
+    github = "malteneuss";
+    githubId = 5301202;
+    name = "Malte Neuss";
+  };
   malte-v = {
     email = "nixpkgs@mal.tc";
     github = "malte-v";
diff --git a/pkgs/tools/misc/ollama-webui/default.nix b/pkgs/tools/misc/ollama-webui/default.nix
new file mode 100644
index 000000000000..db6076843ea5
--- /dev/null
+++ b/pkgs/tools/misc/ollama-webui/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, buildNpmPackage
+, nodePackages
+, fetchFromGitHub
+, runtimeShell
+}:
+
+# We just package the JS frontend part, not the Python reverse-proxy backend.
+# NixOS can provide any another reverse proxy such as nginx.
+buildNpmPackage rec {
+  pname = "ollama-webui";
+  # ollama-webui doesn't tag versions yet.
+  version = "0.0.0-unstable-2023-12-22";
+
+  src = fetchFromGitHub {
+    owner = "ollama-webui";
+    repo = "ollama-webui";
+    rev = "77c1a77fccb04337ff95440030cd051fd16c2cd8";
+    hash = "sha256-u7h2tpHgtQwYXornslY3CZjKjigqBK2mHmaiK1EoEgk=";
+  };
+  # dependencies are downloaded into a separate node_modules Nix package
+  npmDepsHash = "sha256-SI2dPn1SwbGwl8093VBtcDsA2eHSxr3UUC+ta68w2t8=";
+
+  # We have to bake in the default URL it will use for ollama webserver here,
+  # but it can be overriden in the UI later.
+  PUBLIC_API_BASE_URL = "http://localhost:11434/api";
+
+  # The path '/ollama/api' will be redirected to the specified backend URL
+  OLLAMA_API_BASE_URL = PUBLIC_API_BASE_URL;
+  # "npm run build" creates a static page in the "build" folder.
+  installPhase = ''
+    mkdir -p $out/lib
+    cp -R ./build/. $out/lib
+
+    mkdir -p $out/bin
+    cat <<EOF >>$out/bin/${pname}
+    #!${runtimeShell}
+    ${nodePackages.http-server}/bin/http-server $out/lib
+    EOF
+    chmod +x $out/bin/${pname}
+  '';
+
+  meta = with lib; {
+    description = "ChatGPT-Style Web Interface for Ollama";
+    longDescription = ''
+      Tools like Ollama make open-source large langue models (LLM) accessible and almost
+      trivial to download and run them locally on a consumer computer.
+      However, Ollama only runs in a terminal and doesn't store any chat history.
+      Ollama-WebUI is a web frontend on top of Ollama that looks and behaves similar to ChatGPT's web frontend.
+      You can have separate chats with different LLMs that are saved in your browser,
+      automatic Markdown and Latex rendering, upload files etc.
+      This package contains two parts:
+      - `<nix-store-package-path>/lib` The WebUI as a compiled, static html folder to bundle in your web server
+      - `<nix-store-package-path>/bin/${pname}` A runnable webserver the serves the WebUI for convenience.
+    '';
+    homepage = "https://github.com/ollama-webui/ollama-webui";
+    license = licenses.mit;
+    mainProgram = pname;
+    maintainers = with maintainers; [ malteneuss ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad4db1497a82..8ae2be06e344 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -863,6 +863,8 @@ with pkgs;
 
   ollama = callPackage ../tools/misc/ollama {  };
 
+  ollama-webui = callPackage ../tools/misc/ollama-webui {  };
+
   ots = callPackage ../tools/security/ots {  };
 
   credential-detector = callPackage ../tools/security/credential-detector { };
