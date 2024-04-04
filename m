From: "Harry Maclean" <harry@hmac.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deb-s3: init at 0.11.8
Date: Thu, 04 Apr 2024 16:37:43 +0000
Message-ID: <301593.patch.15308d06f57a@nixpkgs.nixlore.dev>
In-Reply-To: <301593@nixpkgs.nixlore.dev>
References: <301593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301593/commits/15308d06f57a4393ba0dd92ba34ef0a606d8b009
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deb-s3/Gemfile      |   3 +
 pkgs/by-name/de/deb-s3/Gemfile.lock |  36 ++++++++++
 pkgs/by-name/de/deb-s3/gemset.nix   | 107 ++++++++++++++++++++++++++++
 pkgs/by-name/de/deb-s3/package.nix  |  36 ++++++++++
 4 files changed, 182 insertions(+)
 create mode 100644 pkgs/by-name/de/deb-s3/Gemfile
 create mode 100644 pkgs/by-name/de/deb-s3/Gemfile.lock
 create mode 100644 pkgs/by-name/de/deb-s3/gemset.nix
 create mode 100644 pkgs/by-name/de/deb-s3/package.nix

diff --git a/pkgs/by-name/de/deb-s3/Gemfile b/pkgs/by-name/de/deb-s3/Gemfile
new file mode 100644
index 000000000000..d62527742265
--- /dev/null
+++ b/pkgs/by-name/de/deb-s3/Gemfile
@@ -0,0 +1,3 @@
+source "https://rubygems.org"
+gem "deb-s3"
+gem "ox"
diff --git a/pkgs/by-name/de/deb-s3/Gemfile.lock b/pkgs/by-name/de/deb-s3/Gemfile.lock
new file mode 100644
index 000000000000..413ce1ffdf5e
--- /dev/null
+++ b/pkgs/by-name/de/deb-s3/Gemfile.lock
@@ -0,0 +1,36 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    aws-eventstream (1.3.0)
+    aws-partitions (1.907.0)
+    aws-sdk-core (3.191.6)
+      aws-eventstream (~> 1, >= 1.3.0)
+      aws-partitions (~> 1, >= 1.651.0)
+      aws-sigv4 (~> 1.8)
+      jmespath (~> 1, >= 1.6.1)
+    aws-sdk-kms (1.78.0)
+      aws-sdk-core (~> 3, >= 3.191.0)
+      aws-sigv4 (~> 1.1)
+    aws-sdk-s3 (1.146.1)
+      aws-sdk-core (~> 3, >= 3.191.0)
+      aws-sdk-kms (~> 1)
+      aws-sigv4 (~> 1.8)
+    aws-sigv4 (1.8.0)
+      aws-eventstream (~> 1, >= 1.0.2)
+    deb-s3 (0.11.8)
+      aws-sdk-s3 (~> 1)
+      thor (~> 1)
+    jmespath (1.6.2)
+    ox (2.14.18)
+    thor (1.3.1)
+
+PLATFORMS
+  arm64-darwin-23
+  ruby
+
+DEPENDENCIES
+  deb-s3
+  ox
+
+BUNDLED WITH
+   2.5.6
diff --git a/pkgs/by-name/de/deb-s3/gemset.nix b/pkgs/by-name/de/deb-s3/gemset.nix
new file mode 100644
index 000000000000..c104cf68b1ae
--- /dev/null
+++ b/pkgs/by-name/de/deb-s3/gemset.nix
@@ -0,0 +1,107 @@
+{
+  aws-eventstream = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0gvdg4yx4p9av2glmp7vsxhs0n8fj1ga9kq2xdb8f95j7b04qhzi";
+      type = "gem";
+    };
+    version = "1.3.0";
+  };
+  aws-partitions = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "099rd4l96c9wprn4z3623p81jah9xi2fm9vx9k070wjx9s0jj3rd";
+      type = "gem";
+    };
+    version = "1.907.0";
+  };
+  aws-sdk-core = {
+    dependencies = ["aws-eventstream" "aws-partitions" "aws-sigv4" "jmespath"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08h9apxdn2aflkg751j4i56ks4750znfbj56w4zlxf4jk7jxkbyk";
+      type = "gem";
+    };
+    version = "3.191.6";
+  };
+  aws-sdk-kms = {
+    dependencies = ["aws-sdk-core" "aws-sigv4"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0fbp2vw5qnyiya63hlmwiqkbh30lipyqplancmhm84ad7i98ambb";
+      type = "gem";
+    };
+    version = "1.78.0";
+  };
+  aws-sdk-s3 = {
+    dependencies = ["aws-sdk-core" "aws-sdk-kms" "aws-sigv4"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1al80phz4x9wwfnr07q1l8h5f0qxgfrrycbg8jvznhxm3zhrakrq";
+      type = "gem";
+    };
+    version = "1.146.1";
+  };
+  aws-sigv4 = {
+    dependencies = ["aws-eventstream"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1g3w27wzjy4si6kp49w10as6ml6g6zl3xrfqs5ikpfciidv9kpc4";
+      type = "gem";
+    };
+    version = "1.8.0";
+  };
+  deb-s3 = {
+    dependencies = ["aws-sdk-s3" "thor"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0p9ar4q7mhnh1ra5c0w4m10hm1pd7j92l9kq145cwf97fxjlklv8";
+      type = "gem";
+    };
+    version = "0.11.8";
+  };
+  jmespath = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cdw9vw2qly7q7r41s7phnac264rbsdqgj4l0h4nqgbjb157g393";
+      type = "gem";
+    };
+    version = "1.6.2";
+  };
+  ox = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0w9gavjrvciip497hpdjpcs2c18vf6cgmlj696ynpaqv96804glr";
+      type = "gem";
+    };
+    version = "2.14.18";
+  };
+  thor = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1vq1fjp45az9hfp6fxljhdrkv75cvbab1jfrwcw738pnsiqk8zps";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+}
diff --git a/pkgs/by-name/de/deb-s3/package.nix b/pkgs/by-name/de/deb-s3/package.nix
new file mode 100644
index 000000000000..7fa9fe602c67
--- /dev/null
+++ b/pkgs/by-name/de/deb-s3/package.nix
@@ -0,0 +1,36 @@
+{ lib, bundlerApp }:
+
+bundlerApp {
+  pname = "deb-s3";
+  exes = [ "deb-s3" ];
+  gemdir = ./.;
+
+  meta = with lib; {
+    description = "A simple utility to make creating and managing APT repositories on S3";
+    longDescription = ''
+      Most existing guides on using S3 to host an APT repository have you using
+      something like reprepro to generate the repository file structure, and
+      then s3cmd to sync the files to S3.
+
+      The annoying thing about this process is it requires you to maintain a
+      local copy of the file tree for regenerating and syncing the next time.
+      Personally, my process is to use one-off virtual machines with Vagrant,
+      script out the build process, and then would prefer to just upload the
+      final .deb from my Mac.
+
+      With deb-s3, there is no need for this. deb-s3 features:
+
+      - Downloads the existing package manifest and parses it.
+      - Updates it with the new package, replacing the existing entry if already
+        there or adding a new one if not.
+      - Uploads the package itself, the Packages manifest, and the Packages.gz
+        manifest. It will skip the uploading if the package is already there.
+      - Updates the Release file with the new hashes and file sizes.
+    '';
+    homepage = "https://github.com/deb-s3/deb-s3";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hmac ];
+    platforms = platforms.unix;
+    mainProgram = "deb-s3";
+  };
+}
