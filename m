From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Thu, 26 Dec 2024 22:15:30 +0000
Message-ID: <354855.c2563133379@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2563133379
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for working on this one. Since some patching is included with the version bump, could you also fix this line? `"-DOPENGL_INCLUDE_DIR=${libGL}/include"` in `generic.nix` The issue is that `libGL` does not contain an include directory; it should be `libGL.dev`. For some reason, it doesn't affect compilation with Qt5, but when Qt6 is used, the incorrect OpenGL include directory causes a bunch of strange CMake errors, and the compilation fails.

Given that the version bump seems fairly stalled due to OS X build timeouts, seems like this change should be made in a separate PR (assuming the current VTK 9.2.6 is compatible with Qt6?).
