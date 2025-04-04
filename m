From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_gst=5Fall=5F1:_1.24.10_=E2=86=92_1.26.0?=
Date: Fri, 04 Apr 2025 10:38:17 +0000
Message-ID: <390268.c2778277496@nixpkgs.nixlore.dev>
In-Reply-To: <390268@nixpkgs.nixlore.dev>
References: <390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390268#issuecomment-2778277496
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing that.

Looking at the source, the only reason why `gstcuda` would not be built on `aarch64-linux` is this `subdir_done` call:

https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/1.26.0/subprojects/gst-plugins-bad/gst-libs/gst/cuda/meson.build#L55

But I do not see why it would regress, it was already present in 1.24:

https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/319f5f07604654b1bf4b58ea416e55324e7d27c4

Howewer, it will be removed in 1.26.1: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/aab14d46e4332046086b0396eac5d450d1437779
