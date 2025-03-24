From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPgrxExtension: mark packages as broken on darwin
Date: Mon, 24 Mar 2025 21:12:24 +0000
Message-ID: <392868.patch.6c13b31afdd8@nixpkgs.nixlore.dev>
In-Reply-To: <392868@nixpkgs.nixlore.dev>
References: <392868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392868/commits/6c13b31afdd8876d43f7ababed52166072552797
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of [1], we can't run initdb / postgres inside the darwin
sandbox, even though it succeeds most of the time. It will lead to hard
to debug build failures eventually.

Since pgrx runs initdb as part of the build... there seems to be no
other way than marking those packages as broken for now. This could be
relaxed once [2] is available, because we could then disable the
checkPhase and all "initdb" for pgrx on darwin.

[1]:
https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2672697582
[2]: https://github.com/pgcentralfoundation/pgrx/pull/1994
---
 .../development/tools/rust/cargo-pgrx/buildPgrxExtension.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index 504ad1a0bbdf..35bc378d1890 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -178,6 +178,11 @@ let
       (args.checkFeatures or [ ])
       ++ (lib.optionals usePgTestCheckFeature [ "pg_test" ])
       ++ [ "pg${pgrxPostgresMajor}" ];
+
+    meta = (args.meta or { }) // {
+      # See comment in postgresql's generic.nix doInstallCheck section
+      broken = (args.meta.broken or false) || stdenv.hostPlatform.isDarwin;
+    };
   };
 in
 rustPlatform.buildRustPackage finalArgs
