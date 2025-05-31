From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 31 May 2025 13:26:56 +0000
Message-ID: <398998.c2925183865@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-2925183865
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if there's an upstream issue for this somewhere?

there are various issues in other projects:
- https://github.com/tauri-apps/tauri/issues/10702
- https://github.com/tauri-apps/tauri/issues/13204
- https://bugs.webkit.org/show_bug.cgi?id=180739
- https://www.reddit.com/r/tauri/comments/16tzsi8/tauri_desktop_app_not_rendering_but_web_does/
- https://askubuntu.com/questions/1493204/apps-using-webkit-like-foliate-wike-caveliar-or-gnome-web-do-not-show-content

some sources also mention `__NV_DISABLE_EXPLICIT_SYNC=1` as possible fix, but I so much glitching on the Nvidia gpu with it that it is unusable.

(we should probably test `WEBKIT_DISABLE_DMABUF_RENDERER=1` again, maybe it works better than disabling the whole composting?)

Seems to be a rather well known issue.

> And should I set WEBKIT_DISABLE_COMPOSITING_MODE=1 or not because of the performance loss.
I could also imagine adding a small wrapper around the executable that always prints something like

I'm not sure. maybe set it in a wrapper when the currently used gpu is Nvidia?

> Does this not happen if deltachat-tauri is built using other methods?

I only know of this problem for nixos, so far. But I think it may also be a problem on other linux distributions.
