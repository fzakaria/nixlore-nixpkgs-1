From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoink: init at 0.5.0
Date: Sat, 18 May 2024 00:18:27 +0000
Message-ID: <312119.c2118519387@nixpkgs.nixlore.dev>
In-Reply-To: <312119@nixpkgs.nixlore.dev>
References: <312119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312119#issuecomment-2118519387
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just use GH notifications, so I'm not getting any emails.

Anyway, if you're getting a lot of commits listed in the interactive rebase, what you can do here is go through the history using the website and pick out the commits that are relevant, ignoring everything else.

For example, for the maintainers commit, https://github.com/NixOS/nixpkgs/pull/312119/commits/cbc6ca48a9edff7fdb788b14d2fca7dd3cdfd4e4 is the original commit, and the follow up commits are https://github.com/NixOS/nixpkgs/pull/312119/commits/adac37fed57ce6c01b2b9ecbd3bb17a27efd4024 and https://github.com/NixOS/nixpkgs/pull/312119/commits/9f579bf1976d123f317ffb3ff1d207284d8fb13b.

As for the package itself, the proper init was in https://github.com/NixOS/nixpkgs/pull/312119/commits/c1ac53356fc40d84035739a2b12f0a1779baf7ce, and the rename was in https://github.com/NixOS/nixpkgs/pull/312119/commits/1ab5ef0f05c4cd807c49e8cb0d2806f941355610

Hence you could wipe out the file shown in the rebase editor, and just write

```
# maintainer commits
pick cbc6ca48a9edff7fdb788b14d2fca7dd3cdfd4e4
squash adac37fed57ce6c01b2b9ecbd3bb17a27efd4024
squash 9f579bf1976d123f317ffb3ff1d207284d8fb13b

# init commits
reword c1ac53356fc40d84035739a2b12f0a1779baf7ce
squash 1ab5ef0f05c4cd807c49e8cb0d2806f941355610
```

Once you do so, you can then fix the second commit's message (which is what `reword` will initiate for you) to `yoink: init at 0.5.0`

I'll mark it as draft for now, just to avoid any pings of other users, in case the rebase goes sideways.
