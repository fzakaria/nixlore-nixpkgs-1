From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-wayland-unwrapped: 1.7.5+wayland2 -> 1.7.5+wayland3
Date: Tue, 05 Mar 2024 22:48:38 +0000
Message-ID: <293547.c1979768402@nixpkgs.nixlore.dev>
In-Reply-To: <293547@nixpkgs.nixlore.dev>
References: <293547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293547#issuecomment-1979768402
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to have some problems with images:
> 
> ```
> Helpers.IconFetcher-WARNING **: 21:33:30.502: Failed to load image: |/run/current-system/sw/share/icons/hicolor/scalable/apps/foot.svg|
>  40 40 Couldn’t recognize the image file format for file “/run/current-system/sw/share/icons/hicolor/scalable/apps/foot.svg” ((nil))
> ```

The previous version was working fine for you?
(trying to to identify if that update is related to that issue or not)

If it's related to the update, could you give us the log with `G_MESSAGES_DEBUG=Helpers.IconFetcher` env var?
(found at https://github.com/davatorium/rofi/discussions/1235 & https://davatorium.github.io/rofi/current/rofi-debugging.5/)

There might be something to do in the non-wayland build to properly support svg icons as mentioned in https://github.com/davatorium/rofi/discussions/1235 🤔
If that's true I believe the previous version of rofi-wayland should also have the error for you (can't check myself all of this at the moment).
