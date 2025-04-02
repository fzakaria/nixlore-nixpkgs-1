From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A Godot update policy (similar to the current CPython Update Schedule)
Date: Wed, 02 Apr 2025 12:48:35 +0000
Message-ID: <395470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395470
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m using a Nix flake to help me develop [a game](https://github.com/Jayman2000/type-that-tune) using the Godot Engine. I recently ran into a problem, and I have ideas for how Nixpkgs could better serve me and other Godot developers.

My game used to use Godot version 4.2.2, but I recently updated it to Godot version 4.3. [The update made it so that the Godot editor crashes when I try to export the game.](https://github.com/Jayman2000/type-that-tune/issues/38) [Godot 4.3 is not the latest stable version of Godot](https://godotengine.org/article/maintenance-release-godot-4-4-1), so the first thing that I need to do is to try upgrading to a newer version of Godot to see if it still crashes. That’s where I ran into a Nixpkgs-related problem.

At the moment, the latest version of Godot that’t available in a stable version of Nixpkgs is Godot version 4.3. One option would be to just use the `godot` package from `nixos-unstable`. I could use an unstable version of Nixpkgs, but it would be nice if I didn’t have to use an unstable version of Nixpkgs just to get a newer version of Godot. After all, I don’t have to use an unstable version of Nixpkgs in order to get Python 3.14, and [Python 3.14 is still in alpha](https://pythoninsider.blogspot.com/2025/03/python-3140-alpha-6-is-out.html). A second option would be to use `overrideAttrs` on `nixos-24.11`’s `godot_4` package. I could use `overrideAttrs`, but it would be nice if I didn’t have to use `overrideAttrs` just to get a newer version of Godot. After all, I don’t have to use `overrideAttrs` in order to get Python 3.14.

Normally, I would just backport the relevant changes to NixOS 24.11, but I can’t do that. [Nixpkgs’s backporting policy says:](https://github.com/NixOS/nixpkgs/blob/b179a7a07f9d69237ec60982983ebf4d1a5e02ff/CONTRIBUTING.md#changes-acceptable-for-releases)

> ### Changes acceptable for releases
> [release-acceptable]: #changes-acceptable-for-releases
>
> Only changes to supported releases may be accepted.
> The oldest supported release (`YYMM`) can be found using
> ```
> nix-instantiate --eval -A lib.trivial.oldestSupportedRelease
> ```
>
> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of backwards-compatible changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes
>
> In addition, major package version updates with breaking changes are also acceptable for:
> - ✔️ Services that would fail without up-to-date client software, such as `spotify`, `steam`, and `discord`
> - ✔️ Security critical applications, such as `firefox` and `chromium`

We can’t backport the relevant changes to NixOS 24.11 because [Godot 4.4 contains breaking changes](https://docs.godotengine.org/en/4.4/tutorials/migrating/upgrading_to_godot_4.4.html) (in general, [minor Godot releases are allowed to include some breaking changes](https://docs.godotengine.org/en/4.4/about/release_policy.html)).

---

The more I think about this problem, the more I wish that the Godot-related packages were treated more like the Python-related packages. Nixpkgs’s [CPython Update Schedule](https://nixos.org/manual/nixpkgs/stable/#python-cpython-update-schedule) allows new versions of Python that contain breaking changes to be introduced into stable versions of Nixpkgs without affecting existing Python users. I think it would be great if Nixpkgs had a similar policy for Godot updates. It would work something like this:

- Each minor version of Godot would be given an attribute path that contains its version number. At the moment, this means that we would have attributes named `godot_4_4`, `godot_4_3`, and `godot_3_6`.
- Whenever a new patch version is released, one of the existing attributes is modified. For example, if Godot 4.4.2 was released, then the `godot_4_4` attribute would be updated. If Godot 3.6.1 was released, then the `godot_3_6` attribute would be updated. (It’s OK to do this because, according to [the Godot release policy](https://docs.godotengine.org/en/4.4/about/release_policy.html), patch releases aren’t supposed to contain breaking changes).
- Whenever a new minor version is released, a new attribute is added. For example, if Godot 4.5 was released, then a `godot_4_5` attribute would be added. If Godot 3.7 was released, then a `godot_3_7` attribute would be added.
- The `godot_4` attribute would be an alias for one of the other attributes. At the moment, it would be an alias for `godot_4_4`.
- The `godot_3` attribute would be an alias for one of the other attributes. At the moment, it would be an alias for `godot_3_6`.
- The `godot` attribute would be an alias for one of the other aliases. At the moment, it would be an alias for `godot_4`.
- PRs to the `master` branch are allowed to change which underlying attribute the aliases refer to, but those PRs aren’t allowed to be backported to `release-` branches. For example, you could update `godot_4` so that it’s an alias for `godot_4_5`, but that change couldn’t be backported.
- Whenever upstream stop supporting a minor version of Godot, one of the attributes is removed. For example, if upstream stops supporting Godot 3.6, then the `godot_3_6` attribute would be removed. If there are no more supported versions of Godot 3, then the `godot_3` attribute would be removed.

(There would also be additional attributes/aliases like `godot_4_3-export-templates`, `godot_4-mono`, etc.).

A policy like this one would allow almost all Godot-related PRs to be backported to stable versions of Nixpkgs. That way, end users would be able to easily access newer versions of Godot while still being insulated from breaking changes until new versions of NixOS are released.

---

Pinging Godot package maintainers:

- @shiryel
- @corngood
- @rotaerk
- @Twey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395470
