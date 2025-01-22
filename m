From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: fix build if pythonSupport is enabled
Date: Wed, 22 Jan 2025 08:38:46 +0000
Message-ID: <372655.c2606604342@nixpkgs.nixlore.dev>
In-Reply-To: <372655@nixpkgs.nixlore.dev>
References: <372655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372655#issuecomment-2606604342
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I don’t think that rebuilding postgres because of changed python package changes is that bad. After all this is not a normal python installation where you need to add three new packages a day from AI libraries to web frameworks. This runs in the DB and everyone should do their best to keep it to a minimum. It also should not do any long running resource intensive tasks to not block the executing worker, which can easily lead to DoS. To not end up with a partly dysfunctional DB in the future only packages that can either be easily replaced or are well maintained and supported should be used. The package should not add potentially big attack surfaces to not compromise security. All this already boils down the package selection process.

So at best this is set once to 1–4 packages and never edited again. The `base58` package from my test flake is a good example for packages added. More advanced functionally should always be done async from outside services that can communicate with the DB via exchange tables and notifications.

If you really want to circumvent the additional builds, the only way might be to build postgres in one package and wrap it in a second one. The second package only sets the `PYTHONPATH` in a wrapper around postgres and the first one does not need to react to any python env changes.
