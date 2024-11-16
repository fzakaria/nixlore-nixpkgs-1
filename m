From: "StoicDeveloper" <StoicDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup: consider optionally initializing repo on activation rather than archive creation
Date: Sat, 16 Nov 2024 07:05:04 +0000
Message-ID: <356386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356386
X-GitHub-Login: StoicDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `doInit` option exists only on `service.borbackup.<name>.jobs`, which means that workflows that create archives using any other method must initialize the repo manually. For example, in my homelab I combine NixOS machines with Debian machines using Nix Home Manager, which provides a user-level borgmatic service. This requires either a janky workaround (such as creating a local nixos job with startAt = "minutely") or manually creating the repos that borgmatic will use. If a `doInit` option were provided in the `repo` object as well, then this would handle all other archive creation use-cases. Is there any particular reason this is not the default already? It should be a straightforward change, and I would be happy to submit a PR if there is no opposition.

@dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356386
