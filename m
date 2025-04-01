From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/72] Add devcontainer and dependabot configurations (#48)
Date: Tue, 01 Apr 2025 12:37:25 +0000
Message-ID: <395161.patch.8ef860863fb2@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/8ef860863fb2bb7a26c009e982f0c24b5af3b5b6
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .devcontainer/Dockerfile        |  5 +++++
 .devcontainer/devcontainer.json |  7 +++++++
 .devcontainer/install-gcc.sh    | 11 +++++++++++
 .github/dependabot.yml          | 14 ++++++++++++++
 4 files changed, 37 insertions(+)
 create mode 100644 .devcontainer/Dockerfile
 create mode 100644 .devcontainer/devcontainer.json
 create mode 100644 .devcontainer/install-gcc.sh
 create mode 100644 .github/dependabot.yml

diff --git a/.devcontainer/Dockerfile b/.devcontainer/Dockerfile
new file mode 100644
index 000000000000..783131a658a7
--- /dev/null
+++ b/.devcontainer/Dockerfile
@@ -0,0 +1,5 @@
+FROM mcr.microsoft.com/devcontainers/cpp:1-ubuntu-24.04
+
+# Install gcc 14
+COPY ./install-gcc.sh /tmp/
+RUN  chmod +x /tmp/install-gcc.sh && /tmp/install-gcc.sh && rm -f /tmp/install-gcc.sh
diff --git a/.devcontainer/devcontainer.json b/.devcontainer/devcontainer.json
new file mode 100644
index 000000000000..5ac2ccee3416
--- /dev/null
+++ b/.devcontainer/devcontainer.json
@@ -0,0 +1,7 @@
+{
+	"name": "C++",
+	"build": {
+		"dockerfile": "Dockerfile"
+	},
+	"postCreateCommand": "git submodule init && git submodule update"
+}
diff --git a/.devcontainer/install-gcc.sh b/.devcontainer/install-gcc.sh
new file mode 100644
index 000000000000..f585af696215
--- /dev/null
+++ b/.devcontainer/install-gcc.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env bash
+# Install gcc-14
+set -e
+
+apt-get update
+apt-get -y install software-properties-common
+add-apt-repository "deb http://archive.ubuntu.com/ubuntu/ noble main universe"
+apt-get update
+apt-get -y install gcc-14 g++-14
+update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-14 10
+update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-14 10
diff --git a/.github/dependabot.yml b/.github/dependabot.yml
new file mode 100644
index 000000000000..34c2103433a0
--- /dev/null
+++ b/.github/dependabot.yml
@@ -0,0 +1,14 @@
+version: 2
+updates:
+ - package-ecosystem: "devcontainers"
+   directory: "/"
+   schedule:
+     interval: monthly
+ - package-ecosystem: "gitsubmodule"
+   directory: "/"
+   schedule:
+     interval: monthly
+ - package-ecosystem: "github-actions"
+   directory: "/"
+   schedule:
+     interval: monthly
