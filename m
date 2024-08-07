From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: drop superfluos git-http-backend
Date: Wed, 07 Aug 2024 15:48:44 +0000
Message-ID: <332977.r2225583423@nixpkgs.nixlore.dev>
In-Reply-To: <332977@nixpkgs.nixlore.dev>
References: <332977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332977#pullrequestreview-2225583423
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Cgit's implementation only supports the dumb variant of the HTTP backend,
while git's `git-http-backend` provides support for the smart one and more.
This makes a huge difference in performance when pulling.
See https://www.git-scm.com/docs/http-protocol, as well as cgitrc(5) and
git-http-backend(1) for more details.

Could you provide more information as how the latter is broken for you?
The NixOS test makes use of it when cloning and is passing fine with the
default module options. I'm also currently using it with no trouble.

Nevertheless, I agree that an option could be added to let the user choose
which backend variant they wish to use.
