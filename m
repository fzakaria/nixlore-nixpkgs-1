From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Tue, 07 May 2024 07:16:53 +0000
Message-ID: <290715.c2097613066@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2097613066
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if there's an security vulnerability in pnpm, for example, and it has to be removed?

A project using a really old pnpm lockfile is very likely vulnerable itself. My understanding is you should be able to upgrade the fetcher without touching the lockfile with the caveat that the output hash could change. Here's [an example](https://github.com/pnpm/pnpm/issues/7934) of this not being the case and subsequently fixed upstream.
