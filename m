From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Tue, 19 Mar 2024 03:58:19 +0000
Message-ID: <293730.c2005709590@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-2005709590
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Cannot scroll using Wacom tablet (driver: xf86-input-wacom). This a bug of all Qt apps. However scrolling works in the image view window (it can zoom the picture), pretty curious.

Image Viewer belongs to `WeChatAppEx` (Chromium-based apps). This is expected.

> - Cannot resize image view window.
> - Cannot change the keyboard shortcut for screenshots.

Yes, can also reproduced. Can you confirm whether these functions are working on UOS?

> - Command line reports `/usr/bin/lsblk` not found. I don't know why WeChat wants to use this, but maybe we can write a script that produces dummy outputs in the FHS env in place of `/usr/bin/lsblk`.

Yes it is technically possible. From my understanding, this is because `WeChat` is trying to collect system info and identify whether your OS is secure. Unfortunately due to the potential ToS violation and legal reason, I may not add additional wrapper to solve this. You are welcome to write your owns' in personal config.

> - There is not any UI response when I click someone's avatar.

Yes, there is no response. Also reproduced on GNOME + X11 environment. Can you confirm whether this function is working on UOS?

> - The app cannot detect my speaker and microphone (so voice calling and notification sound don't work).

Reproduced. ~~Looks like an package issue. Will investigate soon.~~ Looks like `WeChat` does not support `PipeWire` (without pulseaudio support) as media backend. Both microphone and speaker works when I am using `PulseAudio`.
