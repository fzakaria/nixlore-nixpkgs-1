From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 31.3.0 to 31.4.0
Date: Mon, 02 Jun 2025 18:20:40 +0000
Message-ID: <413218.c2931928249@nixpkgs.nixlore.dev>
In-Reply-To: <413218@nixpkgs.nixlore.dev>
References: <413218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413218#issuecomment-2931928249
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha..., so two things:
- `    if: github.repository_owner == 'NixOS'` is still used in codeowners. That's a bad condition, we should condition this on the secrets availability instead like elsewhere.
- In `reviewers.yml` we do better.. with `        if: vars.OWNER_APP_ID`. That works well for forks, where this is not set either. But it doesn't work well for `pull_request` events, because I *think*, that `vars` are available in that context, but `secrets` are not.

Thus, we should condition all of those steps on `if: secrets.XXX`.
