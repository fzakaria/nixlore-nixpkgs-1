From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Sun, 12 Nov 2023 17:36:56 +0000
Message-ID: <267084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Add `maintainers/scripts/get-maintainer.sh` to query `maintainers-list.nix`
  It supports querying by exact match against a maintainer's handle or any of the documented attributes of `maintainers.${handle}`.

- Document the [RFC 39] invitation process to [nixpkgs-maintainers] as it stands now.

- ~~Add new `reinvite-maintainers.yml` workflow, which:~~
  - triggers on comments on #234293, from non-bot users, that contain “invite me” ;
  - checks whether the GitHub user is present in `maintainers-list.nix` (taken from branch `master`) ;
  - invites the user to the [nixpkgs-maintainers] team, created by [RFC 39] ;
  - replies (if successful) to the user, informing them they were invited to the team.

[nixpkgs-maintainers]: https://github.com/orgs/NixOS/teams/nixpkgs-maintainers
[RFC 39]: https://github.com/NixOS/rfcs/blob/master/rfcs/0039-unprivileged-maintainer-teams.md#summary


## Things done

- Tested `get-maintainer.nix`
  - [x] all selectors work, on both existing maintainers and negative queries ;
  - [x] the script always exits with a non-zero exit code when no match was found.
  The latter allows the workflow to more-easily check whether a match exists.

- ~~`reinvite-maintainers.yml` isn't tested yet~~
  I guess the only way to do so would be to test it on a dummy org?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267084
base-commit: eb9a60ef1bf947d260c5943eca0b703b3acc1763
