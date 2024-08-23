From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Fri, 23 Aug 2024 10:55:34 +0000
Message-ID: <323355.c2306838414@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2306838414
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch to detect NixOS distribution

```
diff --git a/modules/computer/os.c b/modules/computer/os.c
index c8bee8d..849a68a 100644
--- a/modules/computer/os.c
+++ b/modules/computer/os.c
@@ -457,6 +457,7 @@ detect_distro(void)
         { DB_PREFIX "distro-release", "fl" },
         { DB_PREFIX "vine-release", "vine" },
         { DB_PREFIX "PartedMagic-version", "pmag" },
+        { DB_PREFIX "NIXOS", "nixos", "NixOS Linux" },
          /*
          * RedHat must be the *last* one to be checked, since
          * some distros (like Mandrake) includes a redhat-relase
```

![image](https://github.com/user-attachments/assets/8cb4f1fb-5e8c-48ab-9609-afc5c9b37f81)
