From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Sat, 13 Apr 2024 11:19:32 +0000
Message-ID: <303590.c2053617435@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#issuecomment-2053617435
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In looking for alternatives, I found that ultimately, `libnotify` is loaded via `dlopen(3)`. I guess the proper fix would be to just have it in `electron-unwrapped`'s `RPATH`, which likely requires some manual `patchelf` invocation. I can look into that, but it will take a few days until I have access to a machine I can reasonably build `electron` on.
