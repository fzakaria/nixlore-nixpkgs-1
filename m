From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Mon, 22 Jul 2024 17:21:53 +0000
Message-ID: <327902.c2243452720@nixpkgs.nixlore.dev>
In-Reply-To: <327902@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#issuecomment-2243452720
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > BTW, You may want to squash those commit update the version into one (and remove you update rev operation) Nixpkgs normally follow a specify release(if release existed), rather than a commit.
>
> How to do it? With "git rebase -i" and than "push -f"?

normally, we recommand to do following operation, but I couldn't guarantee results, please backup all of your file and do it.

1. add a new commit to fixup incorrect version (`-4`），I not sure if done it.
2. using git log to find the previous commit before your commit.
3. use git bash -i <previous commit hash> to go into the rebase CLI.
4. base on the note to change the first words from pick to others ( for the commit you want to operate ) [ which right now should only contains two commit, one for add maintainers and one for add packages.
(squash commit will merge two commit into one)
5. before you makesure everything is correct use git push --force to repush your current branch into here.
