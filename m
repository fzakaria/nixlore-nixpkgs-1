From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Tue, 08 Oct 2024 23:13:27 +0000
Message-ID: <337545.c2400972742@nixpkgs.nixlore.dev>
In-Reply-To: <337545@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#issuecomment-2400972742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building I always receive this error and I couldn't figure out why
```
 ➜ nix build .#mastodon --builders ""
these 3 derivations will be built:
  /nix/store/2wl96f84nac778b1ky53g9qg8035zjcw-yarn-deps.drv
  /nix/store/x70arblcmxr05vp6sx3bm9nldx3nyz6m-mastodon-modules-4.3.0.drv
  /nix/store/ajxm6x5n4j9r7jmqsvzasiw3inyl1f1b-mastodon-4.3.0.drv
resolved derivation: '/nix/store/2wl96f84nac778b1ky53g9qg8035zjcw-yarn-deps.drv' -> '/nix/store/79mr0qkqnkn0hkwkp12xj8rzd4hjyxqa-yarn-deps.drv'
yarn-deps> building '/nix/store/79mr0qkqnkn0hkwkp12xj8rzd4hjyxqa-yarn-deps.drv'
yarn-deps> Running phase: unpackPhase
yarn-deps> unpacking source archive /nix/store/b60mknaf0qfm9b7ggwbyp5kq5znd360b-source
yarn-deps> source root is source
yarn-deps> Running phase: patchPhase
yarn-deps> Running phase: updateAutotoolsGnuConfigScriptsPhase
yarn-deps> Running phase: configurePhase
yarn-deps> no configure script, doing nothing
yarn-deps> Running phase: buildPhase
yarn-deps> ➤ YN0000: Successfully set enableGlobalCache to false
yarn-deps> ➤ YN0000: Successfully set cacheFolder to '/nix/store/5rvf1ihx6yq909p1hsra5wzk6f0j1fjq-yarn-deps'
yarn-deps> ➤ YN0000: · Yarn 4.2.2
yarn-deps> ➤ YN0000: ┌ Resolution step
yarn-deps> ➤ YN0085: │ + typescript@patch:typescript@npm%3A5.5.4#optional!builtin<compat/typescript>::version=5.5.4&hash=b45daf
yarn-deps> ➤ YN0085: │ - typescript@patch:typescript@npm%3A5.5.4#optional!builtin<compat/typescript>::version=5.5.4&hash=379a07
yarn-deps> ➤ YN0000: └ Completed in 0s 461ms
yarn-deps> ➤ YN0000: ┌ Post-resolution validation
yarn-deps> ➤ YN0002: │ @mastodon/mastodon@workspace:. doesn't provide redux (p7a946), requested by react-redux-loading-bar.
yarn-deps> ➤ YN0086: │ Some peer dependencies are incorrectly met; run yarn explain peer-requirements <hash> for details, where <hash> is the six-letter p-prefixed code.
yarn-deps> ➤ YN0000: │
yarn-deps> ➤ YN0000: │ @@ -17400,13 +17400,12 @@
yarn-deps> ➤ YN0000: │    linkType: hard
yarn-deps> ➤ YN0000: │
yarn-deps> ➤ YN0000: │  "typescript@patch:typescript@npm%3A5#optional!builtin<compat/typescript>, typescript@patch:typescript@npm%3A^5.0.4#optional!builtin<compat/typescript>":
yarn-deps> ➤ YN0000: │    version: 5.5.4
yarn-deps> ➤ YN0028: │ -  resolution: "typescript@patch:typescript@npm%3A5.5.4#optional!builtin<compat/typescript>::version=5.5.4&hash=379a07"
yarn-deps> ➤ YN0028: │ +  resolution: "typescript@patch:typescript@npm%3A5.5.4#optional!builtin<compat/typescript>::version=5.5.4&hash=b45daf"
yarn-deps> ➤ YN0000: │    bin:
yarn-deps> ➤ YN0000: │      tsc: bin/tsc
yarn-deps> ➤ YN0000: │      tsserver: bin/tsserver
yarn-deps> ➤ YN0028: │ -  checksum: 10c0/73409d7b9196a5a1217b3aaad929bf76294d3ce7d6e9766dd880ece296ee91cf7d7db6b16c6c6c630ee5096eccde726c0ef17c7dfa52b01a243e57ae1f09ef07
yarn-deps> ➤ YN0000: │    languageName: node
yarn-deps> ➤ YN0000: │    linkType: hard
yarn-deps> ➤ YN0000: │
yarn-deps> ➤ YN0000: │  "unbox-primitive@npm:^1.0.2":
yarn-deps> ➤ YN0000: │
yarn-deps> ➤ YN0028: │ The lockfile would have been modified by this install, which is explicitly forbidden.
yarn-deps> ➤ YN0000: └ Completed
yarn-deps> ➤ YN0000: · Failed with errors in 0s 594ms
error: builder for '/nix/store/79mr0qkqnkn0hkwkp12xj8rzd4hjyxqa-yarn-deps.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/x70arblcmxr05vp6sx3bm9nldx3nyz6m-mastodon-modules-4.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ajxm6x5n4j9r7jmqsvzasiw3inyl1f1b-mastodon-4.3.0.drv' failed to build
```
Edit: turn out I needed a newer yarn version on my branch....
