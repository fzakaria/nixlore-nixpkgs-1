From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 14.0.1 -> 14.0.2
Date: Sat, 12 Oct 2024 20:13:20 +0000
Message-ID: <348036.c2408688214@nixpkgs.nixlore.dev>
In-Reply-To: <348036@nixpkgs.nixlore.dev>
References: <348036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348036#issuecomment-2408688214
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I quickly tried that with ` nixpkgs-review pr 348036`
And it builds on x86_64-linux:
```
10 packages marked as broken and skipped:
rocmPackages.mivisionx rocmPackages.mivisionx-cpu rocmPackages.mivisionx-hip rocmPackages_5.mivisionx rocmPackages_5.mivisionx-cpu rocmPackages_5.mivisionx-hip rocmPackages_5.mivisionx-opencl rocmPackages_6.mivisionx rocmPackages_6.mivisionx-cpu rocmPackages_6.mivisionx-hip

1 package built:
qtcreator
```
But didn't run
```
[nix-shell:~/.cache/nixpkgs-review/pr-348036]$ qtcreator
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
Aborted
```
Might be my fault idk
