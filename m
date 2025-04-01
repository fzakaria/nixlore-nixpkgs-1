From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 11:11:11 +0000
Message-ID: <395109.rc2022647042@nixpkgs.nixlore.dev>
In-Reply-To: <395109.rc2022382775@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.rc2022382775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022647042
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -1,33 +1,51 @@
> [...]
> -    maintainers = with lib.maintainers; [ supinie ];
> +    maintainers =
> +      with lib.maintainers;
> +      [
> +        supinie
> +        oluchitheanalyst
> +      ]
> +      ++ lib.teams.ngi.members;

@OluchiTheAnalyst  You can [break the commit](https://stackoverflow.com/questions/6217156/break-a-previous-commit-into-multiple-commits) into multiple ones. For example:

```
$ git reset HEAD~2
```

Where you can replace `2` with how many commits you'd like to reset

Then:
- stage the maintainers file and commit `maintainers: add oluchitheanalyst`
- stage the the package's maintainers block and commit `cnsprcy: add oluchitheanalyst to maintainers`
- stage the rest of the changes as the update commit
- force push the branch: `git push -f`
