From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: Build failure if package depends on package in git repo that uses workspace inheritance
Date: Sun, 29 Jun 2025 22:59:15 +0000
Message-ID: <406228.c3017239779@nixpkgs.nixlore.dev>
In-Reply-To: <406228@nixpkgs.nixlore.dev>
References: <406228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3017239779
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this:
```patch
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index 183b587c42..40e2cfd270 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -177,6 +177,12 @@
 
     for pkg in metadata["packages"]:
         if pkg["name"] == crate_name:
+            # Prevent an oversight where the code might lie outside of the
+            # directory of a workspace member, which then wouldn't get copied
+            # See https://github.com/NixOS/nixpkgs/issues/406228#issuecomment-3016726595
+            workspace_root = metadata["workspace_root"]
+            if workspace_root is not None:
+                return Path(workspace_root) / "Cargo.toml"
             return Path(pkg["manifest_path"])
 
     return None
```

This did copy the entire cargo workspace (hence source code included) when encountering `avian2d`. But of course it still didn't work with the build: This time it complained that the `Cargo.toml` in the crate root isn't a package manifest, but a virtual one... Apparently this just isn't something cargo supports like this OOTB. 

The only reason it _does_ work when you use the `crates.io` version of `avian2d` is because those are preprocessed by cargo. Luckily you can do the same manually with `cargo package`. I thought of integrating that in the build process of a cargo vendor dir, but that doesn't fly once again specifically for `avian2d`, even with checks disabled:

```ShellSession
(pwd: a copy of the avian git repo, as outputted by vendorStaging)
$ cargo package --frozen -p avian2d --no-verify --no-metadata
error: readme `README.md` does not appear to exist (relative to `/tmp/tmp.HCBev0GHDk/5b80901248e8bf72859e1093c4eafb7e7e0c7762/crates/avian2d`).
Please update the readme setting in the manifest at `/tmp/tmp.HCBev0GHDk/5b80901248e8bf72859e1093c4eafb7e7e0c7762/crates/avian2d/Cargo.toml`.
```

I don't think it's a bad idea to use `cargo package` for git deps except for this specific case though, as we wouldn't need a bunch of python logic and just depend on cargo for building the correct source tree for a given git repository.
