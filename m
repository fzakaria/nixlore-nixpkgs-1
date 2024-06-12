From: "Hexadecimaaal" <Hexadecimaaal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop crashes on receiving screenshare
Date: Wed, 12 Jun 2024 02:48:19 +0000
Message-ID: <318973.c2162001486@nixpkgs.nixlore.dev>
In-Reply-To: <318973@nixpkgs.nixlore.dev>
References: <318973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318973#issuecomment-2162001486
X-GitHub-Login: Hexadecimaaal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unable to reproduce on amdgpu, maybe driver specific?

yeah, i'm on i915, my card is an 8086:a7a0 Intel Corporation Raptor Lake-P [Iris Xe Graphics] (rev 04). (thus the filename iris_dri.so i presume)

now that i checked i'm still on telegram-desktop 5.0.1, will upgrade and try to reproduce again.

> Looks similar to https://github.com/telegramdesktop/tdesktop/issues/26089

yes, the stacktrace does look very similar. the issue references https://github.com/telegramdesktop/tdesktop/issues/25706 and in which the reason was put to be:

> There was a change in Qt 6.4.1 making tdesktop GL code crash (https://github.com/qt/qtbase/commit/81252ea92ada20f97305278471c4fbb702213b9f), it's reverted in tdesktop's Qt patchset, but all third-party builds are affected. If you want crash-less experience, switch to one of the official builds.
