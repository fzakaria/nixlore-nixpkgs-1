From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishin
Date: Fri, 12 Apr 2024 17:29:56 +0000
Message-ID: <262739.c2052184355@nixpkgs.nixlore.dev>
In-Reply-To: <262739@nixpkgs.nixlore.dev>
References: <262739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262739#issuecomment-2052184355
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No luck with any of those solutions for me

@lunik1 You're right, just bumping Electron wasn't enough.
(Forgive me for using this issue for documenting the rationale behind #303638.)

This in particular was due to
- Feishin choosing the [resources path based on `app.isPackaged`](https://github.com/jeffvli/feishin/blob/3976f5e5bfd4719a8882aa2601f41c99392def8e/src/main/main.ts#L103-L105), combined with
- [`process.resourcesPath` currently not being configurable](https://github.com/electron/electron/issues/31121) which, in our case, means it always points to an `electron`-global resources path (since we're re-using the same `electron` binary for packaging multiple applications).

[`app.isPackaged` depends on whether the executable is named `electron`](https://github.com/electron/electron/issues/35153#issuecomment-1202718531); if `executable ~= electron`, it assumes the app is **not** packaged; in our case that means `app.isPackaged` is always false, causing it to fail due to not finding assets, such as the app icon.

After fixing those, it failed because
- the final packaged app depends on additional dependencies specified in [a separate `release/app/package.json`](https://github.com/jeffvli/feishin/blob/3976f5e5bfd4719a8882aa2601f41c99392def8e/release/app/package.json); in the original packaging scripts, this gets installed by `electron-builder install-app-deps` _magic_. In this particular case, it would fail with a missing `mpris-service`, as mentioned in the [initial draft PR](https://github.com/NixOS/nixpkgs/pull/288210#issue-2129430059).

#303638 (which landed on `master`) should have fixed this by
- forcing the app to be recognized as being packaged by [setting `ELECTRON_FORCE_IS_PACKAGED=1`](https://github.com/NixOS/nixpkgs/blob/623ac957cb99a5647c9cf127ed6b5b9edfbba087/pkgs/applications/audio/feishin/default.nix#L92);
- [replacing `process.resourcesPath` with an app-specific resources path](https://github.com/NixOS/nixpkgs/blob/623ac957cb99a5647c9cf127ed6b5b9edfbba087/pkgs/applications/audio/feishin/default.nix#L42-L44); and
- [merging the release app dependencies with the final `node_modules`](https://github.com/NixOS/nixpkgs/blob/623ac957cb99a5647c9cf127ed6b5b9edfbba087/pkgs/applications/audio/feishin/default.nix#L47-L68).

Please let me know if it didn't fix it for you.
