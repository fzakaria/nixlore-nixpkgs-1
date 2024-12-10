From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2: shellcheck fixes
Date: Tue, 10 Dec 2024 12:24:27 +0000
Message-ID: <340489.c2531494744@nixpkgs.nixlore.dev>
In-Reply-To: <340489@nixpkgs.nixlore.dev>
References: <340489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340489#issuecomment-2531494744
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to retro why this ever made it past a channel bump and I don't understand why. `ec2-nixops`  (Which is just a badly named test as it doesn't do anything NixOps specific ; it just tests SSH access) is a channel-blocking test and it failed on this PR so I expect it also failed on Hydra.  That the test was  failing was remarked by multiple people in review and then this was merged anyway. This is not the part I'm interested in though. The part I'm interested in is why our automation didn't catch the issue after merge?

When it got merged I would expect the test to have failed on Hydra and block the channel. Why did this not happen?
