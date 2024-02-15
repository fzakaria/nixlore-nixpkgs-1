From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 15 Feb 2024 09:54:33 +0000
Message-ID: <288992.c1945729958@nixpkgs.nixlore.dev>
In-Reply-To: <288992@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#issuecomment-1945729958
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Congrats for your first PR! Sadly, I think you have not squashed correctly your commits as we [discussed here](https://discourse.nixos.org/t/how-to-find-needed-librarys-for-closed-source-bin-applications/39118/86): if you go to the [commit tab](https://github.com/NixOS/nixpkgs/pull/288992/commits), you will see that a single commit is present instead of two (one for the maintainer, one for the package)… and worse, you also squashed some commits made before yours by others in systemd (explaining the merge issue)… which must definitely be fixed. As I know you are not used to git, the simpler is maybe to:

- first, backup the two files you want to push
```
$ cp maintainers/maintainer-list.nix .
$ cp pkgs/by-name/st/stereotool/package.nix stereotool-package.nix
$ cp pkgs/by-name/st/stereotool/stereo-tool-icon.png .
```
- then move your branch one commit above (you lose the systemd changes, but they will be included back after the PR is merged so no worries)
```
$ git checkout -B add_stereotool HEAD^
```
- check with:
```
$ git log
```
that you see none of your commits.
- Then, restore the maintainer-list file first:
```
$ cp maintainer-list.nix maintainers/maintainer-list.nix
```
With `git diff HEAD` (that basically prints what will be commited next), make sure that only your name is added to the file and no other modification is made. If so, commit with:
```
$ git commit -am "maintainers: add RudiOnTheAir"
```
(you should now see this commit listed in `git log`)
- Finally, copy the icon and package back:
```
$ mkdir -p pkgs/by-name/st/stereotool/
$ cp stereotool-package.nix pkgs/by-name/st/stereotool/package.nix
$ cp stereo-tool-icon.png pkgs/by-name/st/stereotool/
$ git add pkgs/by-name/st/stereotool/package.nix pkgs/by-name/st/stereotool/stereo-tool-icon.png
```
and do again a `git diff` to check that you are only committing these two files. Then, do the commit:
```
$ git commit -am "stereotool: init at 10.21"
```
Now, `git log` should show you two commits of yours (you can inspect them individually if you want with `git show IDOFCOMMIT`). Your can then push the changes as before, using:
```
$ git push --force myfork HEAD
```
