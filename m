From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Mon, 03 Feb 2025 08:31:41 +0000
Message-ID: <376590.c2630277819@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2630277819
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, could you open a PR?

https://github.com/NixOS/nixpkgs/pull/379049

> 
> And is this reproducible on fetchCargoVendor?

I don't know. I checked the source and saw at least this [line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetch-cargo-vendor-util.py#L197). I did a quick test with `shutl.copytree` with an input that does have a dangling symlink and indeed it failed. However, when providing `ignore_dangling_symlinks=True` ([docs](https://docs.python.org/3/library/shutil.html)), the copy operation runs fine. So, *if* this causes a problem, the following could be done.

```diff
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor-util.py b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
index bb70a559fe96..7b94dc5054f1 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor-util.py
+++ b/pkgs/build-support/rust/fetch-cargo-vendor-util.py
@@ -194,7 +194,7 @@ def copy_and_patch_git_crate_subtree(git_tree: Path, crate_name: str, crate_out_
     crate_tree = crate_manifest_path.parent

     eprint(f"Copying to {crate_out_dir}")
-    shutil.copytree(crate_tree, crate_out_dir)
+    shutil.copytree(crate_tree, crate_out_dir, ignore_dangling_symlinks=True)
     crate_out_dir.chmod(0o755)

     with open(crate_manifest_path, "r") as f:
```

Note that I am blindly guessing here. I have no test case for `fetchCargoVendor` and this is beyond my expertise. I'm happy to include the aforementioned patch in the PR but I am not able to test this properly.
