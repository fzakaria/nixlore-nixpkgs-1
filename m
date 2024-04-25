From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drawpile: 2.1.20 -> 2.2.1, cleanup
Date: Thu, 25 Apr 2024 14:25:11 +0000
Message-ID: <306734.c2077336462@nixpkgs.nixlore.dev>
In-Reply-To: <306734@nixpkgs.nixlore.dev>
References: <306734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306734#issuecomment-2077336462
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I've looked into why the `meta.mainProgram` was set for `drawpile` in https://github.com/NixOS/nixpkgs/pull/297084 even though it has more than one binary.

Turs out that this happened because there is also a top-level `drawpile-server-headless`, which does only have the one executable, and is defined by the same source file, so for that package the change was correct … perhaps it would be best to have the value of `mainProgram` depend on whether or not the `buildClient` and `buildServer` flags are set?
