From: "jrobinson-uk" <jrobinson-uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brickstore: init at 0-unstable-2024-05-02
Date: Thu, 09 May 2024 20:45:08 +0000
Message-ID: <309937.c2103393605@nixpkgs.nixlore.dev>
In-Reply-To: <309937@nixpkgs.nixlore.dev>
References: <309937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309937#issuecomment-2103393605
X-GitHub-Login: jrobinson-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You just need to squash [9d16a5f](https://github.com/NixOS/nixpkgs/commit/9d16a5fb3c26655257d84b53b3bf0a05894878ae)

I was sure I did, hmmm

So...
```
git reset --hard HEAD@{812}
Updating files: 100% (45716/45716), done.
HEAD is now at bb280d1bc875 brickstore: v2024.5.2 Fixing editorconfig issue
```

then `git rebase -i HEAD~5` produces:
```
pick 229bf85d5fa8 rustpython: 0.3.0 -> 0.3.1
pick 9d16a5fb3c26 Last Sync: 2024-05-07 21:00:42 (Xen)
pick 7fed93b6e68f brickstore: init at 2024.5.2 https://github.com/rgriebl/brickstore/releases/tag/v2024.5.2
pick d49b7d30f35a brickstore: v2024.5.2 Adding no-download patch to ensure qcoro is fetched and built via fetchFromGitHub
pick bb280d1bc875 brickstore: v2024.5.2 Fixing editorconfig issue
```

which goes to far, so then I `git rebase --abort` and `git rebase -i HEAD~4`, which I edit to:
```
pick 9d16a5fb3c26 Last Sync: 2024-05-07 21:00:42 (Xen)
squash 7fed93b6e68f brickstore: init at 2024.5.2 https://github.com/rgriebl/brickstore/releases/tag/v2024.5.2
squash d49b7d30f35a brickstore: v2024.5.2 Adding no-download patch to ensure qcoro is fetched and built via fetchFromGitHub
squash bb280d1bc875 brickstore: v2024.5.2 Fixing editorconfig issue
```
then 
```
git reset --soft HEAD~1
git rm pkgs/applications/misc/brickstore/default.nix  -f
git rm pkgs/applications/misc/brickstore/no-download.patch -f
git commit -m "maintainers: add legojames!
mkdir pkgs/by-name/br/brickstore
cp /etc/nixos/pkgs/brickstore.nix pkgs/by-name/br/brickstore/package.nix
git add pkgs/by-name/br/brickstore/package.nix
git commit  -m "brickstore: init at 0-unstable-2024-05-02"
git push --force
```
