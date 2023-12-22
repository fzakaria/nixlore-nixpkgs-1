From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.8.3 -> 3.8.4
Date: Fri, 22 Dec 2023 20:54:49 +0000
Message-ID: <276104.c1868063037@nixpkgs.nixlore.dev>
In-Reply-To: <276104@nixpkgs.nixlore.dev>
References: <276104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276104#issuecomment-1868063037
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should add a parameter to the configuration?

The current NixOS `postfix` module has, as far as I know and as I am using it, only "top-level" `.config`, `.submissionOptions`, and `submissionsOptions` options. Adding some special feature flag only results in messed up configs, I am afraid.
Furthermore, with Postfix 3.9, `smtpd_forbid_bare_newline` should [default to `yes`](https://www.postfix.org/postconf.5.html#smtpd_forbid_bare_newline).
