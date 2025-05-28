From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitbucket-server-cli: drop
Date: Wed, 28 May 2025 01:18:24 +0000
Message-ID: <411587.patch.975b2c6d25c0@nixpkgs.nixlore.dev>
In-Reply-To: <411587@nixpkgs.nixlore.dev>
References: <411587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411587/commits/975b2c6d25c063a0b07b5b97c1b5fcf58d3fd840
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No updates since 2015, source code seems to no longer be available, and its
dependencies have vulnerabilities (e.g. CVE-2022-46648, CVE-2022-47318).
---
 .../bitbucket-server-cli/Gemfile              |  2 -
 .../bitbucket-server-cli/Gemfile.lock         | 27 --------
 .../bitbucket-server-cli/default.nix          | 30 ---------
 .../bitbucket-server-cli/gemset.nix           | 66 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 6 files changed, 1 insertion(+), 127 deletions(-)
 delete mode 100644 pkgs/applications/version-management/bitbucket-server-cli/Gemfile
 delete mode 100644 pkgs/applications/version-management/bitbucket-server-cli/Gemfile.lock
 delete mode 100644 pkgs/applications/version-management/bitbucket-server-cli/default.nix
 delete mode 100644 pkgs/applications/version-management/bitbucket-server-cli/gemset.nix

diff --git a/pkgs/applications/version-management/bitbucket-server-cli/Gemfile b/pkgs/applications/version-management/bitbucket-server-cli/Gemfile
deleted file mode 100644
index 8ed325154711..000000000000
--- a/pkgs/applications/version-management/bitbucket-server-cli/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'atlassian-stash'
diff --git a/pkgs/applications/version-management/bitbucket-server-cli/Gemfile.lock b/pkgs/applications/version-management/bitbucket-server-cli/Gemfile.lock
deleted file mode 100644
index 27a6e2c8dd03..000000000000
--- a/pkgs/applications/version-management/bitbucket-server-cli/Gemfile.lock
+++ /dev/null
@@ -1,27 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    addressable (2.5.0)
-      public_suffix (~> 2.0, >= 2.0.2)
-    atlassian-stash (0.7.0)
-      commander (~> 4.1.2)
-      git (>= 1.2.5)
-      json (>= 1.7.5)
-      launchy (~> 2.4.2)
-    commander (4.1.6)
-      highline (~> 1.6.11)
-    git (1.3.0)
-    highline (1.6.21)
-    json (2.0.2)
-    launchy (2.4.3)
-      addressable (~> 2.3)
-    public_suffix (2.0.5)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  atlassian-stash
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/applications/version-management/bitbucket-server-cli/default.nix b/pkgs/applications/version-management/bitbucket-server-cli/default.nix
deleted file mode 100644
index ae722fd47f4e..000000000000
--- a/pkgs/applications/version-management/bitbucket-server-cli/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  bundlerEnv,
-  ruby,
-  bundlerUpdateScript,
-}:
-
-bundlerEnv rec {
-  name = "bitbucket-server-cli-${version}";
-
-  version = (import ./gemset.nix).atlassian-stash.version;
-  inherit ruby;
-  gemdir = ./.;
-
-  pname = "atlassian-stash";
-
-  passthru.updateScript = bundlerUpdateScript "bitbucket-server-cli";
-
-  meta = with lib; {
-    description = "Command line interface to interact with BitBucket Server (formerly Atlassian Stash)";
-    homepage = "https://bitbucket.org/atlassian/bitbucket-server-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      jgertm
-      nicknovitski
-    ];
-    mainProgram = "stash";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/applications/version-management/bitbucket-server-cli/gemset.nix b/pkgs/applications/version-management/bitbucket-server-cli/gemset.nix
deleted file mode 100644
index 0384c22326e6..000000000000
--- a/pkgs/applications/version-management/bitbucket-server-cli/gemset.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  addressable = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1j5r0anj8m4qlf2psnldip4b8ha2bsscv11lpdgnfh4nnchzjnxw";
-      type = "gem";
-    };
-    version = "2.5.0";
-  };
-  atlassian-stash = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1rsf9h5w5wiglwv0fqwp45fq06fxbg68cqkc3bpqvps1i1qm0p6i";
-      type = "gem";
-    };
-    version = "0.7.0";
-  };
-  commander = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0x9i8hf083wjlgj09nl1p9j8sr5g7amq0fdmxjqs4cxdbg3wpmsb";
-      type = "gem";
-    };
-    version = "4.1.6";
-  };
-  git = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1waikaggw7a1d24nw0sh8fd419gbf7awh000qhsf411valycj6q3";
-      type = "gem";
-    };
-    version = "1.3.0";
-  };
-  highline = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "06bml1fjsnrhd956wqq5k3w8cyd09rv1vixdpa3zzkl6xs72jdn1";
-      type = "gem";
-    };
-    version = "1.6.21";
-  };
-  json = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1lhinj9vj7mw59jqid0bjn2hlfcnq02bnvsx9iv81nl2han603s0";
-      type = "gem";
-    };
-    version = "2.0.2";
-  };
-  launchy = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "190lfbiy1vwxhbgn4nl4dcbzxvm049jwc158r2x7kq3g5khjrxa2";
-      type = "gem";
-    };
-    version = "2.4.3";
-  };
-  public_suffix = {
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "040jf98jpp6w140ghkhw2hvc1qx41zvywx5gj7r2ylr1148qnj7q";
-      type = "gem";
-    };
-    version = "2.0.5";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 01437fbd1043..b0058207ea0a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -338,6 +338,7 @@ mapAliases {
   betterbird = throw "betterbird has been removed as there were insufficient maintainer resources to keep up with security updates"; # Added 2024-10-25
   betterbird-unwrapped = throw "betterbird has been removed as there were insufficient maintainer resources to keep up with security updates"; # Added 2024-10-25
   bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
+  bitbucket-server-cli = throw "bitbucket-server-cli has been removed due to lack of maintenance upstream."; # Added 2025-05-27
   bitcoin-unlimited = throw "bitcoin-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
   bitcoind-unlimited = throw "bitcoind-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
   bird = throw "The bird alias was ambiguous and has been removed for the time being. Please explicitly choose bird2 or bird3."; # Added 2025-01-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68f275e9a295..46e23091bddd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1261,8 +1261,6 @@ with pkgs;
     withpcre2 = false;
   };
 
-  bitbucket-server-cli = callPackage ../applications/version-management/bitbucket-server-cli { };
-
   bump2version = with python3Packages; toPythonApplication bump2version;
 
   cgit = callPackage ../applications/version-management/cgit { };
