From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Thu, 17 Oct 2024 12:10:22 +0000
Message-ID: <347792.c2419365186@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2419365186
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure the segfault is actually muvm's fault? I ran into the same issue at first but then realised it was just because muvm was using regular nixpkgs mesa, not Asahi mesa, since `replaceRuntimeDependencies` doesn't apply to packages you `nix build` without including in your system.

After that I ran into muvm hardcoding the path to `systemd-udevd`, which I worked around with this patch + `replaceVars`:
```patch
diff --git a/crates/muvm/src/guest/bin/muvm-guest.rs b/crates/muvm/src/guest/bin/muvm-guest.rs
index 311b2ca..b726547 100644
--- a/crates/muvm/src/guest/bin/muvm-guest.rs
+++ b/crates/muvm/src/guest/bin/muvm-guest.rs
@@ -38,7 +38,7 @@ fn main() -> Result<()> {
     if let Err(err) = mount_filesystems() {
         return Err(err).context("Failed to mount filesystems, bailing out");
     }
-    Command::new("/usr/lib/systemd/systemd-udevd").spawn()?;
+    Command::new("@systemd-udevd@").spawn()?;
 
     setup_fex()?;
 
```
