From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix broken `-I` option
Date: Tue, 15 Oct 2024 22:00:15 +0000
Message-ID: <348886.c2415243894@nixpkgs.nixlore.dev>
In-Reply-To: <348886@nixpkgs.nixlore.dev>
References: <348886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348886#issuecomment-2415243894
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk I think all that needs to be different here is moving `-I` back to where it was before, where it's only added to `extraBuildFlags` and not `copyFlags`. I also think this is a bug in the `nix-copy-closure` man page, which says that it supports `-I` when it clearly doesn't, but of course I don't think we're going to address that in this PR.

```diff
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index d2ce500752..13bf60dfb1 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -102,11 +102,11 @@
       --use-substitutes|--substitute-on-destination|-s)
         copyFlags+=("-s")
         ;;
-      --builders)
+      -I|--builders)
         j="$1"; shift 1
         extraBuildFlags+=("$i" "$j")
         ;;
-      -I|--max-jobs|-j|--cores|--log-format)
+      --max-jobs|-j|--cores|--log-format)
         j="$1"; shift 1
         extraBuildFlags+=("$i" "$j")
         copyFlags+=("$i" "$j")
```

If this suggestion doesn't work for you then I'll merge this as is, but I'd like to make that little change if you don't mind.
