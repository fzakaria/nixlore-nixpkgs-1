From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Tue, 20 Feb 2024 15:13:08 +0000
Message-ID: <289422.c1954430463@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-1954430463
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it works fine in our runner configurations

Ah! the feeling of both shame and hope! Thanks for the kind reply, hopefully my words weren't too pointed, I certainly appreciate the module!

>Please also note that the ["service will clean this directory on each service start"](https://search.nixos.org/options?channel=unstable&show=services.github-runners.%3Cname%3E.workDir&from=0&size=100&sort=relevance&type=packages&query=services.github-runners.%3Cname%3E.workDir).

That might be why I ended up radically reworking the module before dropping it after the recent refactor. :/ Sigh.

>Could you please describe in more detail what you are trying to do and I'll try to help? I'm also happy to review a PR if you come up with a solution to your problem. We're always looking to improve the module 🙂

I did take a crack at it over the weekend, but I do fear it requires more attention, and then that will require more attention to integrate a non-hacky rewrite with what we have now. Of course I don't expect anyone to do this for me, but I don't know when I'll be able to engage with this. And it also sounds like I might be holding it wrong.

---

My apologies for also not making my use-case more clear to guide the conversation --

basically I want the runner's job's workspace directory to persist between runs. Normally I would be quite opposed to this, but re-cloning nixpkgs on each run is an inefficiency and slowness I can't justify.

As far as I know, this is the naive default for self-hosted runners. While again, I like that NixOS tends towards clean-slate, idempotency, I really am seeking a persistent dir.

The other issue is -- my remote CI builder is very memory starved and losing 4.5GB to git checkouts on tmpfs (/run) makes everything that much harder.
