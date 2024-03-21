From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Thu, 21 Mar 2024 20:51:04 +0000
Message-ID: <297487.c2013709759@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2013709759
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I am wrong, but doesn't this conditional to include the library path occurring too late in the stages?

It's a bit weird tbh. [btop defines everything itself if you do not do static linking](https://github.com/aristocratos/btop/blob/main/src/linux/btop_collect.cpp#L160) which is not done by the derivation.

It is then doing the dynamic linking itself: https://github.com/aristocratos/btop/blob/main/src/linux/btop_collect.cpp#L1283 using `dlopen`.
