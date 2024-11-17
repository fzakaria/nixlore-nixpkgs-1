From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 17 Nov 2024 19:27:56 +0000
Message-ID: <351647.c2481451092@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2481451092
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, I've tried what you suggested to get the XP Pen stuff working but now I'm getting error: attribute 'currentSystem' missing for the xppen.nix file. Any ideas?

@damiankorcz  You need to tell the imported nixpkgs that the current system is the same as the main nixpkgs's system (like `x86_64-linux`):

```diff
diff --git a/common/software/xppen.nix b/common/software/xppen.nix
index 1301d55..c854852 100644
--- a/common/software/xppen.nix
+++ b/common/software/xppen.nix
@@ -8,6 +8,6 @@
 
     programs.xppen = {
         enable = true;
-        package = (import inputs.xppen-pr { }).xppen_3;
+        package = (import inputs.xppen-pr { inherit (pkgs) system; }).xppen_3;
     };
}
```

Previously I also used this, but for some reason omitting this worked with in my config.
