From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Tue, 16 Jul 2024 06:39:11 +0000
Message-ID: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GNOME makes a release twice a year, which includes the releases of packages outside of the `gnome` scope (such as `glib` or `gtk4` or [more](https://github.com/NixOS/nixpkgs/pull/319659#issuecomment-2168078414)). To run GNOME updates, we currently query packages based on update script:

https://github.com/NixOS/nixpkgs/blob/45eb64faac1a6fb88d5304bd8f7e8d9e9a4dd442/maintainers/scripts/update.nix#L166-L166

But this this does not find packages that do not use update script so it is a lot of manual work. Also, for point releases, we want to separate updates targetting staging, again requiring manual filtering.

## Proposal

I propose we add `passthru.updateCollections` attribute, which will contain a list of strings. For our use case, we would use the values `"gnome"` and `"staging"`.

Additionally, we would add support for this to `maintainers/scripts/update.nix`.

## Alternatives

- Using [RFC 146: `meta.categories`](https://github.com/NixOS/rfcs/pull/146)
  - That is more for user-facing categories `meta.tags` was not approved.
  - Since GNOME 47 is approaching quickly, I would go with an interim `passthru.updateCollections` for now and migrate to a global solution later, if one emerges.
- Having a attribute list somewhere in Nixpkgs
  - This would be faster to evaluate but that’s probably not an issue for updating.
  - It would be easy to forget to add stuff.
- Modifying maintainer teams infrastructure so that `update.nix` can detect `lib.teams.gnome`
  - Would not handle `staging` distinction.
  - Not clear how to do that in a backwards compatible way.

Not going through the RFC process since this would only affect GNOME packages and I feel like these kind of local changes are better to evolve organically.

cc @bobby285271 @getchoo @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327572
