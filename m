From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Sun, 18 Feb 2024 20:36:39 +0000
Message-ID: <289513.c1951438481@nixpkgs.nixlore.dev>
In-Reply-To: <289513@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#issuecomment-1951438481
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for asking me about this PR @happysalada, and about moving forward with this instead of mine.
In theory that's fine for me, but there's a few things I noticed about this PR in its current state that I want to mention:

If you are making such significant changes to a package, please give a short written explanation somewhere as part of the PR which explains what the reasons for and benefits of that change are. Saying discussions have been had with person X and Y helps a bit, but by itself it maybe makes the process feel even more opaque to readers of the PR, which I don't think should be acceptable. When I look at this PR I feel kind of left/locked out of the process.

As is, by getting rid of that custom installation step, 
* ~~you're removing the `/lib` and `/include` folders. I can only assume that those are obsolete now or that the PR is not done yet, which you could clarify somewhere or mark it as a draft, and~~
* besides breaking the interface of the package, not renaming the content of the `/bin` folder as it was done previously looks like it will create issues if people put the package on their path, since it contains binaries with names like `lookup` and `simple`.

The other side of that issue of renaming binaries is that with whats currently on master it's actually really annoying to switch between something like ollama with llama.cpp from the upstream flake and nixpkgs, because of the different binary names. If you think about renaming all of the outputs, it would be great if you could look into addressing that issue as well.
I have been using this change to get around that: https://github.com/NixOS/nixpkgs/commit/9afa045adaf84417813d6d85cdf2d4e7c7a1ecf2
