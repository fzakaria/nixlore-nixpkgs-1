From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Fri, 30 May 2025 15:33:42 +0000
Message-ID: <410796.c2922717826@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2922717826
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@axelkar 
I decided to leverage `gitUpdater` and `unstableGitUpdater`. I like to use an existing script as much as possible. Now the approach I did is to add a new optional `versionKey` parameter for both script, which defaults to an empty string. An empty string for the `--version-key` of `update-source-version` will actually use `version` by default (which is the case before the added optional parameter).

Now I have set `versionKey` to `unstableVersion` and `stableVersion` respectively. This will update one file the `package.nix` when update is ran for  both `ranger` and `ranger-unstable`.

```bash
[developer@nixos:/development/nixos/nixpkgs]$ nix-shell maintainers/scripts/update.nix --argstr package ranger-unstable

Going to be running update for following packages:
 - ranger-1.9.3-unstable-2025-05-23

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - ranger-1.9.3-unstable-2025-05-23: UPDATING ...
 - ranger-1.9.3-unstable-2025-05-23: DONE.

Packages updated!
```

```bash
[developer@nixos:/development/nixos/nixpkgs]$ nix-shell maintainers/scripts/update.nix --argstr package ranger

Going to be running update for following packages:
 - ranger-1.9.4

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - ranger-1.9.4: UPDATING ...
 - ranger-1.9.4: DONE.

Packages updated!
```
