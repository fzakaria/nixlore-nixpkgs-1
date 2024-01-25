From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: do not include empty sieve_extensions and sieve_global_extensions
Date: Thu, 25 Jan 2024 09:15:40 +0000
Message-ID: <283109.c1909719691@nixpkgs.nixlore.dev>
In-Reply-To: <283109@nixpkgs.nixlore.dev>
References: <283109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283109#issuecomment-1909719691
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it makes more sense to use `nullOr listOf` because maybe some people want to explicitly disable all extensions.

@dotlambda @2xsaiko I changed the module type to `nullOr listOf`, tested it and it works for me (tm). Also tested the case of manually setting the list to `[ ]` to see that I get an empty entry at the end to override the defaults.
