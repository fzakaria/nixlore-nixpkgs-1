From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macchina can't read GPU name from pci.ids
Date: Wed, 02 Oct 2024 16:51:43 +0000
Message-ID: <345963.c2389149021@nixpkgs.nixlore.dev>
In-Reply-To: <345963@nixpkgs.nixlore.dev>
References: <345963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345963#issuecomment-2389149021
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the root case is due to the usage of the `pciid-parser` create, see the [offending code](https://github.com/ilya-zlobintsev/pci-id-parser/blob/14679b10a4a215b214e6619a5c709e19d85e6edb/src/lib.rs#L20).

They do offer a `@hwdata@`, though I'm not directly sure how we could pass that to it. It seems macchina has an abstraction over it called `libmacchina`.. currently investigating.

EDIT: sorry for ping I didn't expect it to actually ping a user.
