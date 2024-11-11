From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: make babashka interpreter and check configurable
Date: Mon, 11 Nov 2024 12:24:24 +0000
Message-ID: <354760.c2468054530@nixpkgs.nixlore.dev>
In-Reply-To: <354760@nixpkgs.nixlore.dev>
References: <354760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354760#issuecomment-2468054530
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The design of argsOrScript is questionable. Instead of hack with if else and `lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript`, I'd rather stick to the simple fixed arrset with destructing. It's a much simple and clean design with easy extensibility. The same used as `writeNim`, `writeJS`, `writePerl`, `writeRuby` etc.

I do added more docs to showcase the example of how to configure different options as suggested.

Keep writing style of the bin version simple for now instead of duplicating the same stuff. Unless doc expert can show me how to link the bin docs to original.
