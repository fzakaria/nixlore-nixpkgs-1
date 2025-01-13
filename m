From: "Yumekui" <Yumekui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: asymptote on Darwin
Date: Mon, 13 Jan 2025 02:14:21 +0000
Message-ID: <373106.c2586056148@nixpkgs.nixlore.dev>
In-Reply-To: <373106@nixpkgs.nixlore.dev>
References: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106#issuecomment-2586056148
X-GitHub-Login: Yumekui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asymptote-2.95 also fails on darwin (both aarch64 and x86_64), so the issue does not seem limited to 2.92. It looks like the Makefile for darwin is missing the `glew.o -lGLX` part, so the following needs to be adjusted: https://github.com/NixOS/nixpkgs/blob/130595eba61081acde9001f43de3248d8888ac4a/pkgs/tools/graphics/asymptote/default.nix#L55-L59
