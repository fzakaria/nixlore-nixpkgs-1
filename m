From: "hallettj" <hallettj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Sat, 23 Mar 2024 22:32:26 +0000
Message-ID: <289664.c2016619933@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-2016619933
X-GitHub-Login: hallettj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `pnpm-lock-export` works on this package, I'd recommend using it as it would allow us to use the same version of the packages as upstream specified.

You're right, and it's probably important to match versions especially with the dependencies fetched via git. Unfortunately `pnpm-lock-export` is not handling git dependencies correctly when I try it. For example when I use `yarn install` I get this in `yarn.lock`:
```
"tauri-plugin-log-api@github:tauri-apps/tauri-plugin-log#v1":
  version "0.0.0"
  resolved "https://codeload.github.com/tauri-apps/tauri-plugin-log/tar.gz/db7255ca2e07fc4d3e6cc5d93f9ccfceacb28901"
  dependencies:
    "@tauri-apps/api" "1.5.3"
```
When I use `pnpm-lock-export` I get this instead:
```
"tauri-plugin-log-api@0.0.0":
  version "0.0.0"
  resolved "https://codeload.github.com/tauri-apps/tauri-plugin-log/tar.gz/19f5dcc0425e9127d2c591780e5047b83e77a7c2"
  integrity "undefined"
  dependencies:
    "@tauri-apps/api" "1.5.3"
```
Note that the git hash in the second matches the hash in the original lock file.

The `pnpm-lock-export` version leads to a build error. I can fix it by doing some fix-up by hand: deleting the `integrity "undefined"` line, and changing the specifier (the part after the `@` on the first line). But then I'm getting an error saying that an esbuild package can't be found. I make experiment some more.
```
gitbutler-ui-modules> yarn config v1.22.19
gitbutler-ui-modules> success Set "yarn-offline-mirror" to "/nix/store/w8rw695xiggyqj1j46lc7v1iz77fh1a9-offline".
gitbutler-ui-modules> Done in 0.01s.
gitbutler-ui-modules> yarn install v1.22.19
gitbutler-ui-modules> [1/4] Resolving packages...
gitbutler-ui-modules> error Can't make a request in offline mode ("https://github.com/tauri-apps/tauri-plugin-log")
gitbutler-ui-modules> info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
gitbutler-ui-modules> Error: Can't make a request in offline mode ("https://github.com/tauri-apps/tauri-plugin-store")
gitbutler-ui-modules>     at MessageError.ExtendableBuiltin (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
gitbutler-ui-modules>     at new MessageError (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
gitbutler-ui-modules>     at RequestManager.request (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:65887:59)
gitbutler-ui-modules>     at GitHubResolver.<anonymous> (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:33912:48)
gitbutler-ui-modules>     at Generator.next (<anonymous>)
gitbutler-ui-modules>     at step (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
gitbutler-ui-modules>     at /nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:328:14
gitbutler-ui-modules>     at new Promise (<anonymous>)
gitbutler-ui-modules>     at new F (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:5305:28)
gitbutler-ui-modules>     at GitHubResolver.<anonymous> (/nix/store/f8nf1q0lffdni21lfw9frd5f9z231nzp-yarn-1.22.19/libexec/yarn/lib/cli.js:307:12)
```
**Edit:** I found out the esbuild problem comes up because `pnpm-lock-export` does not copy `optionalDependencies` to the generated `yarn.lock`
