From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsite: 0-unstable-2025-06-08 -> 0-unstable-2025-06-11
Date: Fri, 20 Jun 2025 08:22:15 +0000
Message-ID: <417993.c2990244136@nixpkgs.nixlore.dev>
In-Reply-To: <417993@nixpkgs.nixlore.dev>
References: <417993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417993#issuecomment-2990244136
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think adding to buildInputs fixes it, we need to use `wrapProgram` and add `${pkgs.go}/bin/go` to PATH but by doing so, we increase the closure size for this package as well as disallow the user to use their installed go version.

Also, I think the error message is clear enough for the user to know what to do immediately.
