From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron_34{,-bin,chromedriver}: init at 34.0.2, electron: 33 -> 34
Date: Sun, 26 Jan 2025 18:59:32 +0000
Message-ID: <376770.r2574361682@nixpkgs.nixlore.dev>
In-Reply-To: <376770@nixpkgs.nixlore.dev>
References: <376770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376770#pullrequestreview-2574361682
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for the ping :)

I'll try to find some more time for this in a few days.

Been thinking about how I would approach `electron_34` source builds lately given I am short on time, I would have to double check quite a lot for init and electron releases tend to regress in some way or another while supported (read: not EOL).

While I am not officially part of the electron maintainers and rather just helping them out given they are also short on time and/or taking a break, I feel like making a call here to split this PR:

I suggest we only init the binary variant and electron-chromedriver (which is binary-only anyway) in this PR and defer the update script fix required for the electron_34 source build and the electron_34 source build itself into a separate PR.
 
This should allow us to merge this `electron_34` init fairly quickly and unblock consumers within nixpkgs instead of delaying this for however long.

For this, please modify your commits as follows:
- `electron: fix update script not working for v34` (drop, deferred)
- `electron_34-bin: init at 34.0.1` (use, amend the patch at the bottom of this comment)
- `electron_34: init at 34.0.1, electron-chromedriver_34: init at 34.0.1` (split, keep only the `electron-chromedriver_34: init at 34.0.1` bit)

And then an additional commit updating `electron` and `electron-chromedriver` to refer to `electron_34` and `electron-chromedriver_34` instead of `electron_33` and `electron-chromedriver_33` like previously done in 13843720ae111bb54d43d832dd93674fac8b6983:

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44e5466c0e69..3dd9dfbd14ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7588,9 +7588,9 @@ with pkgs;
   electron_32 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_32 then electron-source.electron_32 else electron_32-bin;
   electron_33 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_33 then electron-source.electron_33 else electron_33-bin;
   electron_34 = electron_34-bin;
-  electron = electron_33;
-  electron-bin = electron_33-bin;
-  electron-chromedriver = electron-chromedriver_33;
+  electron = electron_34;
+  electron-bin = electron_34-bin;
+  electron-chromedriver = electron-chromedriver_34;
 
   autoconf = callPackage ../development/tools/misc/autoconf { };
   autoconf213 = callPackage ../development/tools/misc/autoconf/2.13.nix { };
```

So your log should look something like:
- `electron_34-bin: init at 34.0.1`
- `electron-chromedriver_34: init at 34.0.1`
- `electron{,-bin,-chromedriver}: 33 -> 34`

I you need help with that, feel free to ask. I can also force-push to your PR if that's easier for you.

---

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36c410249162..44e5466c0e69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7587,6 +7587,7 @@ with pkgs;
   electron_31 = electron_31-bin;
   electron_32 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_32 then electron-source.electron_32 else electron_32-bin;
   electron_33 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_33 then electron-source.electron_33 else electron_33-bin;
+  electron_34 = electron_34-bin;
   electron = electron_33;
   electron-bin = electron_33-bin;
   electron-chromedriver = electron-chromedriver_33;
```
