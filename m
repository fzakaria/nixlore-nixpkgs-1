From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 11:26:30 +0000
Message-ID: <400760.c2821022375@nixpkgs.nixlore.dev>
In-Reply-To: <400760@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#issuecomment-2821022375
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I have already noticed that my colcon specific pull requests lead to problems, because of course there are a lot of change operations in pkgs/toplevel/python-packages.nix

I imagine that is due to `colcon` packages occupying similar / adjacent locations in `pkgs/toplevel/python-packages.nix`, so that a merge conflict occurs whenever you update local branches?
I usually `git checkout` the file from master, and readd the changes by hand. Feel free to let me know if you find a nicer way to do this 😄 

>Is it possible to pack several package declarations into one pull request?

You may indeed submit multiple packages in a pull request, as long as they each have their own commit.
Do note that this does increase PR quality difficulty, as you will need to order your commits appropriately (every commit you submit to nixpkgs should be buildable, which won't work if a commit depends on a package that is added in the following commit).
It also carries the same risk of repetitive feedback, as you could repeat the mistake across the commits.
You would also need to adjust the PR title accordingly to list action taken for each package, which I personally find becomes unwieldy, as PR title conventions for python packages lead to long enough titles as is already.

Combined with the fact that larger PRs likely correlate with reviewers missing things they could have seen in smaller PRs, I find it is usually best to simply submit one PR per package when initializing new packages. 
But of all of that is ultimately up to you 😄
