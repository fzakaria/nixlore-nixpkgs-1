From: "DeeKahy" <DeeKahy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copycat: init at 001
Date: Fri, 06 Sep 2024 18:38:22 +0000
Message-ID: <340103.c2334618847@nixpkgs.nixlore.dev>
In-Reply-To: <340103@nixpkgs.nixlore.dev>
References: <340103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340103#issuecomment-2334618847
X-GitHub-Login: DeeKahy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it seems to be copying the files in .git, is that expected?

If it prints `Found .gitignore file, adding its contents to the blacklist` and the gitignore contains `/.git` then it should not copy the contents of the .git folder. Otherwise yes it would add them to the clipboard.

> when I run it in a small-ish git repo I do seem to get a lot of broken pipe errors: https://gist.github.com/eclairevoyant/cc9771406a86c71b78eddbeb241350d5

This happens sometimes. I'm assuming it has something to do with a file currently being open in another application, but I haven't been able to find a fix for it yet.
Does it still happen in a different smallish project that isn't currently running or open in any editor?
