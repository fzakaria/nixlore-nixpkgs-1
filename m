From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchFromGitHub: use of the API endpoint only when fetching tarball
Date: Sat, 08 Mar 2025 10:08:31 +0000
Message-ID: <388166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388166
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/321484 introduced a bug when when`forceFetchGit=true`.

This PR revert the change only for this case.

The previous PR made work cases like:
```bash
nix-build -E 'let pkgs = import ./nixpkgs {}; in pkgs.fetchFromGitHub {owner = "<username>"; repo = "<repo>"; rev = "HEAD"; hash = ""; private=true; forceFetchGit=false; }'
```
You should see the download working and nix complaining about hash
mismatch.

Now if you take the case where `forceFetchGit=true`, this is a different
story:
```bash
nix-build -E 'let pkgs = import ./nixpkgs {}; in pkgs.fetchFromGitHub {owner = "<username>"; repo = "<repo>"; rev = "HEAD"; hash = ""; private=true; forceFetchGit=true; }'
```
Logs look like:
```
Initialized empty Git repository in /nix/store/<hash>-source/.git/
fatal: could not read Username for 'https://github.com': No such device or address
fatal: could not read Username for 'https://github.com': No such device or address
fatal: could not read Username for 'https://github.com': No such device or address
fatal: could not read Username for 'https://github.com': No such device or address
Unable to checkout HEAD from https://github.com/<username>/<repo>.git.
```
I was using `forceFetchGit` for the exact reason the previous PR was made, I will move to `forceFetchGit=false` now.
I'm seeing the issue only now since I'm updating a project from 24.05 that wasn't affected to 24.11.

Still the previous PR was a broke usage of `fetchFromGitHub` force private repository when `forceFetchGit` is used.

I believe this should be backported to 24.11 too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/388166
base-commit: 742e1fdecbbe014d7a34a2e1edfef08b13ce690d
