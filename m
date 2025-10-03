From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Fri, 03 Oct 2025 06:13:51 +0000
Message-ID: <414394.c3364399443@nixpkgs.nixlore.dev>
In-Reply-To: <414394@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#issuecomment-3364399443
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm switching from systemd-boot to refind with the following changes in my config:
```
-  boot.loader.systemd-boot.enable = true;
-  boot.loader.timeout = 0;
+  boot.loader.grub.enable = false;
+  boot.loader.refind.enable = true;
```
The result is that refind doesn't enumerate generations:
https://github.com/user-attachments/assets/cea1099d-aef6-459b-8f2d-701a441834f8
Thankfully, systemd-boot is still here and I can boot into the old generation with it, otherwise I wouldn't be able to boot at all.

Do I need to set some other option to get it to work?
