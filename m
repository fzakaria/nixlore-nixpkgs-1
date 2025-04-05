From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 10:09:58 +0000
Message-ID: <396271.r2744854383@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#pullrequestreview-2744854383
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, welcome to nixpkgs. Thank you for your contribution :+1:.

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set (macos build could be added later)
- [ ] `meta.maintainers` is set **incorrectly**.
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (N/A)
- [x] patches that are remotely available are fetched rather than vendored (N/A)

##### Possible improvements
- You could add a build for darwin as they provide disk images for that.
- Since you set yourself as a maintainer, you should add that name to `maintainers/maintainer-list.nix`.
- You should merge that stack of commits into one with `git rebase -i`.
- ~~The file is still not formatted, you can run `nix-shell --run "nixfmt ./pkgs/by-name/fr/freedownloadmanager/package.nix"` to fix that.~~ Edit: nevermind, you fixed it while I was writing this review. Nevertheless, next time, you could use [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&show=nixfmt-rfc-style) to make sure upfront that it will pass in CI.

##### Comments
- `meta.mainProgram` got set to `"fdm"`, but when building it actually is `"freedownloadmanager"`.
- It might be debatable wether or not this package is relevant to nixpkgs as:
    - It's proprietary
    - It's x86_64 only
    - There already exist some FOSS alternatives like [varia](https://giantpinkrobots.github.io/varia/).
- But of course it could be said that this program is popular under windows users and including it could improve the migration experience (maybe that also goes for you @scriptod911).
