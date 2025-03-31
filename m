From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libbytesize
Date: Mon, 31 Mar 2025 18:01:23 +0000
Message-ID: <384581.c2766998019@nixpkgs.nixlore.dev>
In-Reply-To: <384581@nixpkgs.nixlore.dev>
References: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581#issuecomment-2766998019
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof Setting `PYTHONDONTWRITEBYTECODE = 1;` seems to resolve the issue by preventing Python from generating .pyc files during the build. However, from my research, this means that every time a package imports libbytesize, Python will have to recompile the .py files at runtime instead of using precompiled bytecode.

Would this be an acceptable tradeoff?
