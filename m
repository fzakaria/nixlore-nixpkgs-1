From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Mon, 22 Dec 2025 23:20:26 +0000
Message-ID: <422308.c3684516577@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#issuecomment-3684516577
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, it's the headers making the difference.

IMHO we're holding this wrong then: like, why have a "package" for something that's not supposed to be its own package? Sure, header-only libraries are a thing, but `ext-uri` isn't header-only: https://github.com/php/php-src/tree/php-8.5.1/ext/uri/uriparser

If we need it anyways by default, what's the reason for not making this part of `pkgs.php` itself?
