From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: fix cross-compile to Windows
Date: Thu, 07 Nov 2024 20:06:50 +0000
Message-ID: <344079.c2463115254@nixpkgs.nixlore.dev>
In-Reply-To: <344079@nixpkgs.nixlore.dev>
References: <344079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344079#issuecomment-2463115254
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LoganEvans I would have thought that one doesn't need to explicitly refer to a threading library at all like this? ~~What error do you get without doing so?~~

> An alternative (not used here) approach would be to rely on the `_WIN32` precompiler directive. The abseil code is designed to not import `pthread.h` when that symbol is defined. However, this definition is not currently preserved from the mingw compiler. It's not clear what fix would enable this approach.

This looks correct to me. In my experience MinGW does define `_WIN32` --- we use that in Nix itself for its Windows builds, for example. What exactly is going on?
