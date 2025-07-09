From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] theia: init at 1.63.2
Date: Wed, 09 Jul 2025 07:11:34 +0000
Message-ID: <423710.c3051440606@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710#issuecomment-3051440606
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Notes

i think i finally get the gist of safely & completely removing a useful branch locally.

well,
* for a local-only branch, _if just pushed_ , one can just use the `--delete --force` combo and avoid the hassle-ous steps 1,2,5,6 altogether.
but the condition applies, so it aint foolproof.
* for a branch developed in sync with upstream (i.e. with one or more push-fetch-pulls in the past), the steps 1,2 are already done.

details
```console
$ # 0.  Set/configure the remote destination for branch, then Push branch per that configuration
$ git push --set-upstream origin theia-framework 

$ # 1.  Configure tracking the remote branch: to enable git to check the remote "merged" status
$ git remote set-branches origin --add theia-framework

$ # 2.  To fetch the remote branch to enable check status of local branch against it
$ git fetch origin theia-framework

$ # 3.  Can't delete current branch
$ git switch theia

$ git branch --delete --verbose theia-framework

$ # 5.  Revert step 2.:  Delete the fetched data of remote branch
$ git branch --delete --remotes --verbose origin/theia-framework

$ # 6.  Revert step 1.:  Check the '.git/config' file and 
$ # remove the `[remote "origin"].fetch` entry corresponding to theia-framework
$ # so that it is not automatically fetched again

```
