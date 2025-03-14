From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] akkoma: migrate to pkgs/by-name
Date: Fri, 14 Mar 2025 14:35:14 +0000
Message-ID: <389844.patch.aa7d01a8e00d@nixpkgs.nixlore.dev>
In-Reply-To: <389844@nixpkgs.nixlore.dev>
References: <389844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389844/commits/aa7d01a8e00d6cb316c74ac8e93482414882660a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma/mime.exs    | 14 +++++
 pkgs/by-name/ak/akkoma/package.nix | 85 ++++++++++++++++++++++++++++++
 pkgs/servers/akkoma/default.nix    | 85 ------------------------------
 pkgs/servers/akkoma/mime.exs       | 14 -----
 pkgs/top-level/all-packages.nix    |  2 +-
 5 files changed, 100 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/ak/akkoma/mime.exs
 create mode 100644 pkgs/by-name/ak/akkoma/package.nix
 delete mode 100644 pkgs/servers/akkoma/default.nix
 delete mode 100644 pkgs/servers/akkoma/mime.exs

diff --git a/pkgs/by-name/ak/akkoma/mime.exs b/pkgs/by-name/ak/akkoma/mime.exs
new file mode 100644
index 000000000000..1340ea9cdb39
--- /dev/null
+++ b/pkgs/by-name/ak/akkoma/mime.exs
@@ -0,0 +1,14 @@
+config :mime, :types, %{
+  "application/xml" => ["xml"],
+  "application/xrd+xml" => ["xrd+xml"],
+  "application/jrd+json" => ["jrd+json"],
+  "application/activity+json" => ["activity+json"],
+  "application/ld+json" => ["activity+json"],
+  "image/apng" => ["apng"]
+}
+
+config :mime, :extensions, %{
+  "xrd+xml" => "text/plain",
+  "jrd+json" => "text/plain",
+  "activity+json" => "text/plain"
+}
diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
new file mode 100644
index 000000000000..c2d6995049e0
--- /dev/null
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  beamPackages,
+  fetchFromGitea,
+  cmake,
+  file,
+  nixosTests,
+  nix-update-script,
+}:
+
+beamPackages.mixRelease rec {
+  pname = "akkoma";
+  version = "3.15.1";
+
+  src = fetchFromGitea {
+    domain = "akkoma.dev";
+    owner = "AkkomaGang";
+    repo = "akkoma";
+    tag = "v${version}";
+    hash = "sha256-6qsqTguEVu9t6dW8c+VAE5Z7D3FbQ0S2ZfAN5qy7Xak=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ file ];
+
+  mixFodDeps = beamPackages.fetchMixDeps {
+    pname = "mix-deps-${pname}";
+    inherit src version;
+    hash = "sha256-nWtY5eohP9pv/vS9FuCh2nlPxLJ2Y4IRmve5in328DU=";
+
+    postInstall = ''
+      substituteInPlace "$out/http_signatures/mix.exs" \
+        --replace-fail ":logger" ":logger, :public_key"
+
+      # Akkoma adds some things to the `mime` package's configuration, which
+      # requires it to be recompiled. However, we can't just recompile things
+      # like we would on other systems. Therefore, we need to add it to mime's
+      # compile-time config too, and also in every package that depends on
+      # mime, directly or indirectly. We take the lazy way out and just add it
+      # to every dependency – it won't make a difference in packages that don't
+      # depend on `mime`.
+      for dep in "$out/"*; do
+        mkdir -p "$dep/config"
+        cat ${./mime.exs} >>"$dep/config/config.exs"
+      done
+    '';
+  };
+
+  postPatch = ''
+    # Remove dependency on OS_Mon
+    sed -E -i 's/(^|\s):os_mon,//' \
+      mix.exs
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  postBuild = ''
+    # Digest and compress static files
+    rm -f priv/static/READ_THIS_BEFORE_TOUCHING_FILES_HERE
+    mix do deps.loadpaths --no-deps-check, phx.digest --no-compile
+  '';
+
+  passthru = {
+    tests = with nixosTests; {
+      inherit akkoma akkoma-confined;
+    };
+
+    inherit mixFodDeps;
+
+    # Used to make sure the service uses the same version of elixir as
+    # the package
+    elixirPackage = beamPackages.elixir;
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "ActivityPub microblogging server";
+    homepage = "https://akkoma.social";
+    changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mvs ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
deleted file mode 100644
index c2d6995049e0..000000000000
--- a/pkgs/servers/akkoma/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  beamPackages,
-  fetchFromGitea,
-  cmake,
-  file,
-  nixosTests,
-  nix-update-script,
-}:
-
-beamPackages.mixRelease rec {
-  pname = "akkoma";
-  version = "3.15.1";
-
-  src = fetchFromGitea {
-    domain = "akkoma.dev";
-    owner = "AkkomaGang";
-    repo = "akkoma";
-    tag = "v${version}";
-    hash = "sha256-6qsqTguEVu9t6dW8c+VAE5Z7D3FbQ0S2ZfAN5qy7Xak=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ file ];
-
-  mixFodDeps = beamPackages.fetchMixDeps {
-    pname = "mix-deps-${pname}";
-    inherit src version;
-    hash = "sha256-nWtY5eohP9pv/vS9FuCh2nlPxLJ2Y4IRmve5in328DU=";
-
-    postInstall = ''
-      substituteInPlace "$out/http_signatures/mix.exs" \
-        --replace-fail ":logger" ":logger, :public_key"
-
-      # Akkoma adds some things to the `mime` package's configuration, which
-      # requires it to be recompiled. However, we can't just recompile things
-      # like we would on other systems. Therefore, we need to add it to mime's
-      # compile-time config too, and also in every package that depends on
-      # mime, directly or indirectly. We take the lazy way out and just add it
-      # to every dependency – it won't make a difference in packages that don't
-      # depend on `mime`.
-      for dep in "$out/"*; do
-        mkdir -p "$dep/config"
-        cat ${./mime.exs} >>"$dep/config/config.exs"
-      done
-    '';
-  };
-
-  postPatch = ''
-    # Remove dependency on OS_Mon
-    sed -E -i 's/(^|\s):os_mon,//' \
-      mix.exs
-  '';
-
-  dontUseCmakeConfigure = true;
-
-  postBuild = ''
-    # Digest and compress static files
-    rm -f priv/static/READ_THIS_BEFORE_TOUCHING_FILES_HERE
-    mix do deps.loadpaths --no-deps-check, phx.digest --no-compile
-  '';
-
-  passthru = {
-    tests = with nixosTests; {
-      inherit akkoma akkoma-confined;
-    };
-
-    inherit mixFodDeps;
-
-    # Used to make sure the service uses the same version of elixir as
-    # the package
-    elixirPackage = beamPackages.elixir;
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "ActivityPub microblogging server";
-    homepage = "https://akkoma.social";
-    changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ mvs ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/servers/akkoma/mime.exs b/pkgs/servers/akkoma/mime.exs
deleted file mode 100644
index 1340ea9cdb39..000000000000
--- a/pkgs/servers/akkoma/mime.exs
+++ /dev/null
@@ -1,14 +0,0 @@
-config :mime, :types, %{
-  "application/xml" => ["xml"],
-  "application/xrd+xml" => ["xrd+xml"],
-  "application/jrd+json" => ["jrd+json"],
-  "application/activity+json" => ["activity+json"],
-  "application/ld+json" => ["activity+json"],
-  "image/apng" => ["apng"]
-}
-
-config :mime, :extensions, %{
-  "xrd+xml" => "text/plain",
-  "jrd+json" => "text/plain",
-  "activity+json" => "text/plain"
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7950345c2af..79b47517fb71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -922,7 +922,7 @@ with pkgs;
     type = "OPN";
   };
 
-  akkoma = callPackage ../servers/akkoma {
+  akkoma = callPackage ../by-name/ak/akkoma/package.nix {
     beamPackages = beam_nox.packages.erlang_26.extend (self: super: {
       elixir = self.elixir_1_16;
       rebar3 = self.rebar3WithPlugins {
