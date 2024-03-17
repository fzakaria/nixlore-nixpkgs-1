From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: add giflib build dependency
Date: Sun, 17 Mar 2024 23:22:48 +0000
Message-ID: <296681.c2002655193@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681#issuecomment-2002655193
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I believe I've confirmed that Bruno makes no use of Canvas being built with optional `giflib` support, so we are really talking about a bug (from the perspective of Nix) with how the Canvas NodeJS library determines whether that library should be used or not. The Canvas tool forces any downstream project to build their distributions in isolated environments or else risk their own developer machine polluting the native compilation of the canvas library.
