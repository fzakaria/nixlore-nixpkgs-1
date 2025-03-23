From: "xerz-one" <xerz-one@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sun, 23 Mar 2025 23:24:08 +0000
Message-ID: <386514.c2746545566@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2746545566
X-GitHub-Login: xerz-one
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, another package left to fix: `gnome-control-center` fails to even start building due to a missing `wayland-scanner`, dragged from a new dependency, `libgxdp` https://github.com/GNOME/libgxdp/blob/e68375c7aced97705953b8e3b30af9f17991153b/src/meson.build#L23

doesn't seem like anything else should be missing, so adding that dependency should be it: https://github.com/GNOME/gnome-control-center/compare/81903ef..060864d#diff-30d8f6be6320feeacf686be94f48c70869b52630e01ea625f0f15adc0d57c3e4
