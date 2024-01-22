From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Mon, 22 Jan 2024 22:43:09 +0000
Message-ID: <270727.c1904958957@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#issuecomment-1904958957
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the derivation that creates the static users is reproducible, this should all work as desired.

Hm, even if it's reproducible, is it *stable*? As in, when I add a new user, will all the other users reproduce the same uids? Like, gen 1:

```
root: uid 0
alice: uid 1000
```

and gen 2:

```
root: uid 0
bob: uid 1000
alice: uid 1001
```

This would be a problem.
