From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 17:38:33 +0000
Message-ID: <281576.rc1457784228@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457602266@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457784228
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

I think I'm not sure to understand what you are talking about when with the "new concept introduced by this PR"?

My approach is the following: those two setup hooks have bash (and thus logic) code in common. Code duplication is bad, as shown already by Daniel's patch that needed to touch both files, so let's factor out the commonalities. Basically I just want a helper function and a way to "import" it. `addDriverPath` sounds exactly the same: it's a helper function used in other hooks. So I mostly copied what `addDriverPath` does, that is to add a new setup hook that just provides a helper functionality, here `autoFixElfFiles`, because that sounded rather simple.

There might be a better way to do that. Maybe I can just source the other file from the setup hooks, without having to add this new setup hook just to provide a bash function?

But, although I'm not a Nixpkgs expert, I must admit I find the idea of adding a kind of custom phase (although I reckon it's not an actual new phase) and relying on a global variable's name to know what actions to perform sounds more complicated and more like "spooky action at a distance".  Also I imagine there would be ordering constraints, as you would need to make sure that `autoFixElfsHooks` has been populated when the hook finally run.

That being said, I totally understand the familiarity argument.

I think passing commands to other commands isn't uncommon in bash (that's what we do with `postFixupHooks` in the end, we just stuck it in a global array, and the implementation pops it, but at some point it just runs a string stored there as a command - I find using a function instead, when everything can be done locally, simpler.

What do you think? I don't feel strongly either way, but sometimes the Nixpkgs way just feels a bit...overcomplicated and harder to follow :sweat_smile:
