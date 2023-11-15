From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Wed, 15 Nov 2023 15:27:06 +0000
Message-ID: <267084.c1812746098@nixpkgs.nixlore.dev>
In-Reply-To: <267084@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#issuecomment-1812746098
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great initiative and the workflow makes sense.

Thanks, for both the compliment and review  <3

> The logic will probably need to be moved to the bot that invites maintainers due to the security restrictions of GHA.

As mentioned above, it would be possible to give the workflow an externally-managed token with org-level permissions... but apparently GitHub's “fine-grained” permissions aren't sufficient to create a token (PAT or as an app) that can only add users to a specific team.  >_>'

If that's the case, I completely agree this need to be a bot running on NixOS infrastructure; adding it to the current invitation bot would be somewhat tricky because:
- [Its public repo][rfc39] might not be up-to-date (last commit almost 2y ago)
- It's a program which checks its state files against a given copy of `maintainers-list.nix`, called [in a script][service] that runs twice hourly; the script handles updating a local copy of `nixpkgs` and synchronising the bot state with the [`rfc39-record`] repo.
  That's very different from a bot triggered by replies on an issue, which:
  - would IMO best be implemented though a webhook so it doesn't need persistent state: that means no state management, no backups, etc.;
    a webhook handler needs to be a persistent service that can accept network connections from GitHub
  - should presumably answer contributors queries much quicker, both so it is obvious that the query succeeded, and to ensure they do not forget or otherwise miss the new invitation (which has a short validity period)

[rfc39]: https://github.com/NixOS/rfc39
[service]: https://github.com/NixOS/nixos-org-configurations/blob/master/modules/rfc39.nix#L34
[`rfc39-record`]: https://github.com/NixOS/rfc39-record

At that point, I'd suggest implementing that as a full on “app,” since it wouldn't be significantly more complex, and the UX could be vastly better:
- contributor visits `https://{bikeshed me later}` ;
- they are redirected to GitHub (as part of an OAuth flow) and get an authorization request for the app to know which GitHub account they are logged in as ;
- after accepting, GitHub redirects them back to the app ;
- the app checks their account info against `maintainers-list.nix` and performs the API call adding the contributor to the team;
  - upon success, the user gets redirected directly to the right page to see the pending invitation, and can immediately accept it;
  - if it failed, the users gets served a page explaining why:
    - either they weren't in `maintainers-list.nix`, and the app can provide the exact `nix` snippet that should be found there (say, they could have typo'd `githubId`) ;
    - or GitHub's API call failed, and the precise error can be provided.

If that would be the preferred solution, I could have a stab at implementing it.
