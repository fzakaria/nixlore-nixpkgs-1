From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gns3-gui: fix running on Wayland
Date: Wed, 08 Nov 2023 19:39:12 +0000
Message-ID: <262437.c1802534249@nixpkgs.nixlore.dev>
In-Reply-To: <262437@nixpkgs.nixlore.dev>
References: <262437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262437#issuecomment-1802534249
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using GNOME on NixOS unstable, we also have an additional report in #265087 who is using Wayland on an unspecified compositor. You need to run on a compositor on which QT defaults Wayland to on or set `QT_QPA_PLATFORM=wayland`. Otherwise it can default to XCB/X11 which brings a bunch of issues with high-DPI scaling.

@lorenz Thanks for the explanations!
I managed to reproduce the issue on my laptop and indeed, looks like adding `qt5.qtwayland` as propagatedBuildInputs is a resolution.
