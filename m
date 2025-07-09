From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Wed, 09 Jul 2025 23:11:17 +0000
Message-ID: <417613.c3054389221@nixpkgs.nixlore.dev>
In-Reply-To: <417613@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#issuecomment-3054389221
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 when running test with xvfb backend, it complains 
```
2025-07-10 07:07:01.941 (   0.004s) [    7FFFEFC74D00]vtkXOpenGLRenderWindow.:1452  WARN| Failed to load GLX. Please install OpenGL drivers.
libEGL warning: Not allowed to force software rendering when API explicitly selects a hardware device.
Segmentation fault (core dumped)
```
you can valid this by runing 
```
$out/bin/vtkProbeOpenGLVersion 
```

Does xvfb backend has an optional opengl support that i can enable it in headlessDisplayHook.
