From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 22:27:09 +0000
Message-ID: <357113.c2495672991@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495672991
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about splitting the outputs? 

No that doesn't make sense. 
Again: Uv is a _build tool_, it can build and install packages for _any_ Python3 interpreter, and wrapping one up in the build of Uv makes no semantic sense what so bloody ever.

Even bringing an unrelated Python into the  _build closure_ is hugely problematic. 
This causes rebuilds of downstream packages that depend on the top-level attribute just because it's needlessly tacked on Python interpreter of some arbitrary version.
This is _unacceptable_ for a build tool.
