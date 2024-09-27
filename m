From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: make symlinkJoin support pname+version alone
Date: Fri, 27 Sep 2024 20:34:04 +0000
Message-ID: <344645.r2334590748@nixpkgs.nixlore.dev>
In-Reply-To: <344645@nixpkgs.nixlore.dev>
References: <344645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344645#pullrequestreview-2334590748
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, this is fine. We could finesse it a little:

1. Better error message if nothing is specified.
2. Better error message if name AND pname || version is specified
3. Better error message if pname but not version is specified and vice versa
4. Don't pass through the pname or version into runCommand's derivationArgs (name already omitted)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
