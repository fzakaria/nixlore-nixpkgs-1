From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Sun, 03 Mar 2024 12:53:42 +0000
Message-ID: <291451.c1975151125@nixpkgs.nixlore.dev>
In-Reply-To: <291451@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#issuecomment-1975151125
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this on a Arch Linux Machine with Nix installed. I will test on my NixOS machine (where my version of zoho-mail worked) on the weekend and update here after.

I have now tested the package on my NixOS machine and it runs fine. One thing I changed during my build process is 
```
-  src = fetchurl {
-    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v${version}.AppImage";
+src = requireFile {
+    name = "zoho-mail-desktop-lite-x64-v1.6.1.AppImage";
+    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v1.6.1.AppImage";
     hash = "sha256-dXl46ELcuQS4e9geNPUV0hB+LKOru9q5oCc8ar3/9Mo=";
   };
```
This was done to skip the download phase that was timing out for me. As it builds successfully against the original PR on my work machine, I think this part can be safely skipped.
