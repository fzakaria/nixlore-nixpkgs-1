From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl: fix context detection under NixOS
Date: Sat, 17 May 2025 21:35:43 +0000
Message-ID: <401498.r2848404771@nixpkgs.nixlore.dev>
In-Reply-To: <401498@nixpkgs.nixlore.dev>
References: <401498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401498#pullrequestreview-2848404771
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A simple

```
import moderngl
moderngl.init_context()
```

was enough to reproduce the failure to load the libraries.

It'll still fail later if it cannot find a window OpenGL support, but a simple pygame one is sufficient. Thanks!

Reviewed-by: flokli <flokli@users.noreply.github.com>
