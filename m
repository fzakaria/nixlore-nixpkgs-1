From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Wed, 04 Jun 2025 01:45:28 +0000
Message-ID: <407768.c2938015185@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2938015185
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered a bind mount to swap out the backing store below /var/lib/kanidm? If so, why doesn't that work for you?

That's what I've done as a temporary solution

> Leaving the module as-is simplifies maintenance, because fewer considerations need to be made about the management of the `StateDirectory=`.

While I agree that it could make things simpler, Kanidm has the `db_path` option for a reason - making the option read only is entirely due to its implementation on NixOS.

Apart from the DB folder and the certificates, what else is there to worry about? What exactly do you mean about `StateDirectory`? 

Also keep in mind that I have *not* made the changes to simplify things yet - I'm waiting on #409310 to be merged till I rebase. Once it is the underlying issue will be solved, and all that remains is a quick note about a `ReadWritePath`, or a simple function that adds the parent folder automatically, assuming it doesn't conflict (I'm awaiting the PR to run some tests).
