From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Tue, 24 Dec 2024 11:30:11 +0000
Message-ID: <354855.c2561018707@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2561018707
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this one.
Since some patching is included with the version bump, could you also fix this line?
`"-DOPENGL_INCLUDE_DIR=${libGL}/include"` in `generic.nix`
The issue is that `libGL` does not contain an include directory; it should be `libGL.dev`.
For some reason, it doesn't affect compilation with Qt5, but when Qt6 is used, the incorrect OpenGL include directory causes a bunch of strange CMake errors, and the compilation fails.
