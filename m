From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.pam.u2f.settings.authfile` with `nixos-install` when using relative paths due to `pathInStore`
Date: Mon, 09 Dec 2024 22:39:05 +0000
Message-ID: <363593.c2529686189@nixpkgs.nixlore.dev>
In-Reply-To: <363593@nixpkgs.nixlore.dev>
References: <363593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363593#issuecomment-2529686189
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug with `pathInStore`, not in `security.pam`.

The decision to use `pathInStore` comes from [this comment](https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1352827496). It could be that `path` is more appropriate given your use case. Maybe @infinisil has a perspective on that?

As a workaround, you may be able to use `writeText`.
