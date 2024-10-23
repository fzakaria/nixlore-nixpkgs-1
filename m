From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: init at 2.0.2
Date: Wed, 23 Oct 2024 14:30:06 +0000
Message-ID: <350476.c2432415313@nixpkgs.nixlore.dev>
In-Reply-To: <350476@nixpkgs.nixlore.dev>
References: <350476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350476#issuecomment-2432415313
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nevermind, I just found that using `gdk-pixbuf`'s `setupHook` can achieve the same thing

I was wrong again - `_gdkPixbufCacheBuilder_DO_NOT_USE` is indeed needed. What `webp-pixbuf-loader` has is `lib/gdk-pixbuf-2.0/2.10.0/webp-loaders.cache` not `lib/gdk-pixbuf-2.0/2.10.0/loaders.cache`, so `gdk-pixbuf.setupHook` wasn't able to pick it up. Pipeline cached WebP images as JPEGs under `~/.cache/tubefeeder/` and hided the problem. I'm reverting the GDK_PIXBUF_MODULE_FILE change
