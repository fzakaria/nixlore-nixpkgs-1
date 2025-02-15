From: "HeNeugier" <HeNeugier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: 1.20.3 -> 1.20.4
Date: Sat, 15 Feb 2025 15:59:41 +0000
Message-ID: <382203.c2660981999@nixpkgs.nixlore.dev>
In-Reply-To: <382203@nixpkgs.nixlore.dev>
References: <382203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382203#issuecomment-2660981999
X-GitHub-Login: HeNeugier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll recount what I did and where I think I went wrong.
1. (Where I think I went wrong) I created a new branch with the same name as the remote instead of pulling the remote branch by running `git branch patch-1` which should have been: `git switch patch-1`
1. `git checkout 9f888bcdabbb32b08665724af51f1a4cc85b0093`
2. `git commit --amend` and changed the message to match `vintagestory: 1.20.3 -> 1.20.4`
3. `git push --force-with-lease origin patch-1`

So, if I understand correctly, what I have done is not push my commit to the remote branch since I was still in detached HEAD state and instead just overwrote my remote `patch-1` with `master` which did not include my commit. 

I believe I have now remedied this by checking out the specific `9f888b` commit and adding it as a new `tmp` branch then force pushing this via the same method to `patch-1` but now the SHA has changed which I assume is because I broke my own branch structure with those first commands.

I guess the last piece I'm missing is how to update this pr with the new SHA

Sorry for the hassle, I haven't tried to change the message of a remote commit before. Thank you for your patience and assistance with this :)
