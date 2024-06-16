From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix check without qt
Date: Sun, 16 Jun 2024 16:52:30 +0000
Message-ID: <303916.c2171769132@nixpkgs.nixlore.dev>
In-Reply-To: <303916@nixpkgs.nixlore.dev>
References: <303916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303916#issuecomment-2171769132
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be because of this:
> This should be `nativeCheckInputs`.

Well not really, afaik the build does work normally and the package isn't broken when `enableQt = true`. It's only when building without qt in any build inputs that the test needs to be removed/disabled (you could unconditionally add it to the check inputs but that would kind of defeat most of the purpose of disabling qt and building without it).

As an aside, sure, perhaps it should be moved and the derivation could use `strictDeps = true;` to enforce it, but that's not what I'm trying to address in this PR.
