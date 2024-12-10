From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine module - tray icon not loading and apps.json created as read-only.
Date: Tue, 10 Dec 2024 03:31:15 +0000
Message-ID: <361790.c2530179503@nixpkgs.nixlore.dev>
In-Reply-To: <361790@nixpkgs.nixlore.dev>
References: <361790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361790#issuecomment-2530179503
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LizardByte/Sunshine/blob/f73eb88ba9f35477ab0466048e7a60ffdf93317c/src/platform/linux/misc.cpp#L273 probably this -- I bet we just need to patch the path. it still may not work with `CAP_SYS_ADMIN` or as a service because `xdg-open` might not like that, but it may at least work if run as normal user.
