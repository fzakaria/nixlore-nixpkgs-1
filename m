From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant: can't get wifi up and running on RPI4
Date: Tue, 03 Dec 2024 00:10:09 +0000
Message-ID: <361239.c2513236927@nixpkgs.nixlore.dev>
In-Reply-To: <361239@nixpkgs.nixlore.dev>
References: <361239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361239#issuecomment-2513236927
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I was on completely the wrong track entirely.

This changed fixed it. 

```
-    networks = { PENGUINS.psk = "ext:PSK_PENGUINS"; };
+    networks = {PENGUINS.pskRaw = "ext:PSK_PENGUINS";};
```

The docs led me to believe that `pskRaw` is for hex format passwords only. But plan-text passwords also work fine.
