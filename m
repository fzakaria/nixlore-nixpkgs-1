From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Thu, 18 Apr 2024 17:16:42 +0000
Message-ID: <292468.c2064623718@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2064623718
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot get behind making packaging harder if the only potential benefit is it (sometimes) looks "cleaner".

Understandable, though do we have to remove all `with lib;`'s when setting `meta`? In the example you gave, there's two version variables. Not all packages will have duped variables. With the move to what #119942 implemented, maybe we could still use `with lib;` as there would be `finalAttrs.version` and so `lib.version` wouldn't collide. With smaller or simpler packages, maybe we could still use `with lib;` and if issues do arise then we could make the change?
