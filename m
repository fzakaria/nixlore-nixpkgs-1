From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: bambu-studio, orca-sclicer: update
Date: Thu, 27 Jun 2024 11:10:50 +0000
Message-ID: <321685.c2194406975@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685#issuecomment-2194406975
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oddlama I added the patch, but It seems to not make any difference as far as I can tell See log: https://logs.ofborg.org/?key=nixos/nixpkgs.321685&attempt_id=061878a3-47f7-45a0-bbda-51f5019611ee

I just saw that the bambu studio package already has a workaround for this, but the patches get overwritten in the orca slicer package. So you probably just want to remove the whole `patches = [...]`  from orca slicer to inherit them from bambu studio.

This fixes the meshboolean thing, but you will still have to investigate why bambu studio fails.
```
orca-slicer> /build/source/src/libslic3r/ObjColorUtils.hpp:5: fatal error: opencv2/opencv.hpp: No such file or directory
```
But this seems like a new error.
