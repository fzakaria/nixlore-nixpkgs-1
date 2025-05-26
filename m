From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 26 May 2025 23:57:05 +0000
Message-ID: <388463.r2869244890@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#pullrequestreview-2869244890
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some minor issues with defaultText still:

Assigning a string to defaultText does not render it "as-is"; instead `renderOptionValue` will serialises the string value using `lib.generators.toPretty`.

If you want to include raw text/markdown in an `example` or `defaultText`, use `lib.literalMD`. If you want to include a literal nix expression, use `lib.literalExpression`.
