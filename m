From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4: Fails to cross compile
Date: Tue, 13 May 2025 19:22:11 +0000
Message-ID: <406813.c2877690805@nixpkgs.nixlore.dev>
In-Reply-To: <406813@nixpkgs.nixlore.dev>
References: <406813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406813#issuecomment-2877690805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zint` does have a separate `lib` output since https://github.com/NixOS/nixpkgs/commit/29a546bbf5a6f2097e8b71546ef714976493ef87. But all outputs still need to be built when cross compiling.

I would probably suggest having `zint` not build the Qt GUI, since there are no consumers in Nixpkgs, and then creating separate `zint-qt` package that would build it.

cc @azahi @SuperSandro2000
