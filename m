From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Mon, 22 Jan 2024 13:56:22 +0000
Message-ID: <270727.c1904055991@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1904055991
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the etc builder does not work with `time.timeZone`:

```diff
diff --git a/nixos/tests/activation/perlless.nix b/nixos/tests/activation/perlless.nix
index 4d784b4542f4..947c6ffff819 100644
--- a/nixos/tests/activation/perlless.nix
+++ b/nixos/tests/activation/perlless.nix
@@ -13,6 +13,8 @@

     virtualisation.mountHostNixStore = false;
     virtualisation.useNixStoreImage = true;
+
+    time.timeZone = "UTC";
   };

   testScript = ''
```

fails the build.
