From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: postgresql [multiple versions] - broken package
Date: Mon, 13 Jan 2025 07:13:56 +0000
Message-ID: <371348.c2586355799@nixpkgs.nixlore.dev>
In-Reply-To: <371348@nixpkgs.nixlore.dev>
References: <371348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371348#issuecomment-2586355799
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way that released like this could be prioritized in future?

The big number of rebuilds caused by an upgrade is the problem.

A first step to reduce the rebuilds is #359659. This will not bring us all the way, as mentioned in the PR's description. But if we do this:

> The only way to get the number of rebuilds lower would be to package postgresqlTestHook as a separate postgresql derivation.

Then the number of rebuilds for updating the PostgreSQL derivation could possibly be low enough to merge this directly without staging.
