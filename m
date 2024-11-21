From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhsenv-rootfs
Date: Thu, 21 Nov 2024 20:19:17 +0000
Message-ID: <357426.c2492187596@nixpkgs.nixlore.dev>
In-Reply-To: <357426@nixpkgs.nixlore.dev>
References: <357426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357426#issuecomment-2492187596
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
index f765a96d3e08..1bd1e032e688 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
@@ -251,6 +251,8 @@ fn build_env(out: &Path, plan: HashMap<PathBuf, PathBuf>) -> anyhow::Result<()>
     fs::create_dir_all(out)?;

     for (dest, src) in plan {
+        eprintln!("Will symlink {src:?} to {dest:?}...");
+
         let full_dest = out.join(&dest);
         let dest_dir = full_dest
             .parent()
```
Can you apply this patch to your nixpkgs, rebuild with it and then post the build log?
