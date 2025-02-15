From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: install missing icons
Date: Sat, 15 Feb 2025 10:34:03 +0000
Message-ID: <381004.c2660862227@nixpkgs.nixlore.dev>
In-Reply-To: <381004@nixpkgs.nixlore.dev>
References: <381004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381004#issuecomment-2660862227
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: Sorry for being late here, can you show some more screenshots before and after this PR (so we can confirm the issue is fixed)? ~~(otherwise I would prefer reverting this PR and re-opens the original issue so we can get more info)~~ heh actually I managed to reproduce this :bow:

In https://github.com/NixOS/nixpkgs/issues/380751 we can find that even `scanner-symbolic` icon is not showing ([reference](https://github.com/GNOME/simple-scan/blob/ec6856e52da8e81daf70d73b0ce41e4dd42ed891/data/ui/app-window.ui#L202C52-L202C68)), which usually actually comes from Adwaita icon theme and not this package:

https://github.com/user-attachments/assets/1f825962-f63e-4651-95b8-0f1677870109
https://github.com/user-attachments/assets/1add33c8-854b-4774-9249-c666f35de4bf

Also all icons in this PR are [gresourced](https://github.com/GNOME/simple-scan/blob/ec6856e52da8e81daf70d73b0ce41e4dd42ed891/data/meson.build#L58), which is [quite common practice](https://docs.elementary.io/develop/apis/gresource#icons) when the icon is e.g. not fdo.
