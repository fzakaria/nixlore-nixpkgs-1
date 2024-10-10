From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LogSeq: Pin electron 27 until upstream is updated
Date: Thu, 10 Oct 2024 18:30:21 +0000
Message-ID: <347293.c2405782339@nixpkgs.nixlore.dev>
In-Reply-To: <347293@nixpkgs.nixlore.dev>
References: <347293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347293#issuecomment-2405782339
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked locally and pinning electron_28 does not solve the issues. This is not the first time this happens and logseq devs (I am one too) need to be better at updating their electron deps.

Pinning electron_27 does work, I did it like this:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8198b782e9a9..6ca7af238c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5418,6 +5418,10 @@ with pkgs;

   loccount = callPackage ../development/tools/misc/loccount { };

+  logseq = callPackage ../by-name/lo/logseq/package.nix {
+    electron = electron_27;
+  };
+
   long-shebang = callPackage ../misc/long-shebang { };

   lssecret = callPackage ../misc/lssecret {};
```

Is this a better way to do it?
