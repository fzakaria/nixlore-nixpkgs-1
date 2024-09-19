From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGis fails to start with an exception
Date: Thu, 19 Sep 2024 09:28:53 +0000
Message-ID: <341351.c2360485394@nixpkgs.nixlore.dev>
In-Reply-To: <341351@nixpkgs.nixlore.dev>
References: <341351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341351#issuecomment-2360485394
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expanded the Swap file quite a good deal and the compilation succeeded. At some point it took 22 GB of RAM. However, I still get the same exception when I start QGis (see below).
>
> In the meantime I will add myself to the trusted users.
>
> ```
> $ qgis
> (process:105355): Gtk-WARNING **: 10:16:49.274: Locale not supported by C library.
> 	Using the fallback 'C' locale.
> Gtk-Message: 10:16:49.275: Failed to load module "xapp-gtk3-module"
> Gtk-Message: 10:16:49.299: Failed to load module "canberra-gtk-module"
> Gtk-Message: 10:16:49.299: Failed to load module "canberra-gtk-module"
> Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
> Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
> Fatal: Could not initialize GLX
> QGIS died on signal -1Could not attach to process.  If your uid matches the uid of the target
> process, check the setting of /proc/sys/kernel/yama/ptrace_scope, or try
> again as the root user.  For more details, see /etc/sysctl.d/10-ptrace.conf
> ptrace: Operation not permitted.
> No thread selected
> No stack.
> gdb returned 256
> 
> [1]+  Aborted                 (core dumped) qgis
> ```
That's the issue with GPU driver which should be fixed using nixGL .
