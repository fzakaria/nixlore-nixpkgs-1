From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcCross: set to `null` rather than using `assert` in nonsense scenarios
Date: Tue, 10 Sep 2024 21:25:21 +0000
Message-ID: <340331.c2342037812@nixpkgs.nixlore.dev>
In-Reply-To: <340331@nixpkgs.nixlore.dev>
References: <340331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340331#issuecomment-2342037812
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I don't understand -- `libcCross` being `null` in the native case certainly _seems_ to prevent its usage.

The relevant callsite appears to be here:

https://github.com/NixOS/nixpkgs/blob/948e6dc5858275586b0ce7bf7e6b38be3ada9e35/pkgs/development/compilers/gcc/common/configure-flags.nix#L116-L119

If there were a warning, it would fire on these lines.

The check for `null` was added by @trofi in https://github.com/NixOS/nixpkgs/commit/34636efceda7a89d6f0bb66d63e422fd1f215da3.
