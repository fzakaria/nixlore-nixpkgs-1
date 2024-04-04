From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Thu, 04 Apr 2024 06:42:42 +0000
Message-ID: <298983.c2036313486@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2036313486
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm sorry, I try to avoid accepting excessively pedantic or trivial change suggestions to discourage them. If you insist on these changes, can you please explain:
> > ```
> > 1. in what way the inclusion of "individually" there changes the meaning of that sentence
> > ```
>
> In a flake context these files were also copied into the store, but due to the way of the _entire_ flake contents being copied, and the store path being content-addressed by all contents, that resulted in overeager restarts.

If as you say you want the release notes to not be "squishy" and "raise more questions", including the word "individually" doesn't convey any of what you explained here.
> > ```
> > 2. how "too often, or too little" is more descriptive than what it was previously
> > ```
>
> Too often as described in the previous section, too little, as in it being a plan path (outside flake usages) that wasn't interpolated into the store at all.

I and anyone else reading this thread will understand what you meant by "too often, or too little", but someone reading this in the release notes without this context will find your version less clear.
> > ```
> > 3. why "always" is wrong when the idempotent nature of switching to the same config is assumed to be nix's default behavior
> > ```
>
> It did not trigger a service reload in case you were not changing any of the flake contents, only if you did other changes, that resulted in a new content-addressed hash of the flake contents

Yes, we both know how switching to an existing config works. I was asking why we explicitly need to call attention to nix's well known default behavior of not restarting services that are already running.
> > ```
> > 4. if/why these changes are significant enough to block the PR
> > ```
>
> I'd like release notes to be correct. As shown in the previous points, the description was not correct. I also removed the flake-specific parts, as there's also other (non-flake) ways to trigger the same undesired behaviour. Hence the correction. You can also keep the flake mentioning as an example to make it easier to grasp, but the explanation of the underlying issue should be correct.

I too would like the release notes to be correct. Your explanations haven't convinced me that the description is incorrect. Even if you have a contrived example that can trigger this, the examples given here give enough clarity about the issue it solved. If you want the explanation to be "coorect", "too often or too little" is very far from that ideal. That being said, I'm interested to see what other ways you know of triggering this behavior.
> > I don't mean any offense, and it's nothing personal. I appreciate anyone taking the time out of their day to review PRs. This is just a policy I've adopted to address the "death by a thousand nitpicks" problem nixpkgs PRs suffers from.
>
> And I agree, but these release notes are something read by people in half a year again, the current version is a bit squishy and raises more questions, but especially when it comes to dealing with secrets we should apply an extra bit of care.

Again, "individually" and "too often, or too little" are "squishy and raise more questions". As for this concern about secrets that keeps coming up in this thread, more than half of the options in nixos modules have the _potential_ to commit secrets into the nix store. If you add a secret in a nix option, you are adding that secret to the nix store. You can add `systemd.services.<name>.script = "echo my_gpg_private_key"` just as easily as `restartTriggers = [ ./my_gpg_private_key ]`. If this is a concern, please create an RFC to print a warning for every string and path option in nixpkgs.

tl;dr, I am not convinced that your suggestions improve this PR. If anything, I think it makes things less clear. In the absence of more compelling arguments, I will not be making these changes.
