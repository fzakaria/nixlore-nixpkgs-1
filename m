From: "kf5grd" <kf5grd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_keybase/kbfs/keybase-gui_6.2.3_=E2=86=92_6.?= =?utf-8?q?2.4?=
Date: Wed, 03 Jan 2024 00:46:04 +0000
Message-ID: <278277.c1874729928@nixpkgs.nixlore.dev>
In-Reply-To: <278277@nixpkgs.nixlore.dev>
References: <278277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278277#issuecomment-1874729928
X-GitHub-Login: kf5grd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Updating` keybase and restarting kbfs fixes the recent certificate issue.)

@eyeinsky  did you verify that kbfs is working properly, and that the `private`, `public`, and `team` folders exist under `~/keybase` (or wherever you've configured the mountpoint)?

kbfsfuse is suddenly failing to mount my kbfs directory on all of my systems. the error message that shows up in the logs when the service fails to start is `mount helper error: fusermount: mount failed: Operation not permitted`.

i've been able to fix it by copying the service from nixpks into my own configs and commenting out the `PrivateTmp = true;` line. i'm not familiar enough with the implications of that change to know whether the kbfs service in nixpkgs should be updated to remove that line or not. i'm also not positive that i'm not the only one running into this, but i've seen it on several machines now so it seems likely (unless i'm just doing the wrong thing on all of my machines somehow)
