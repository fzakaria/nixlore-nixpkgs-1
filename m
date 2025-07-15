From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Tue, 15 Jul 2025 17:38:35 +0000
Message-ID: <423837.c3074604754@nixpkgs.nixlore.dev>
In-Reply-To: <423837@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#issuecomment-3074604754
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you look at the diff in aggregate, it should look exactly the same as before (I only modified URLs to use HTTPS). But individually, each commit is intended for a different purpose. Roughly speaking, I think it can be tested like this:
> 
> ```
> sudo nix-collect-garbage -d
> git clone -b use-https-sources-when-possible https://github.com/jonhermansen/nixpkgs.git
> cd nixpkgs
> nixpkgs-review rev HEAD~1 # files will be downloaded here but fail to verify
> nixpkgs-review rev HEAD # files retrieved via HTTPS should all be verified here, if not, bug
> ```

Unfortunately, this verification doesn't really work.

Assume you put the hash "A" down for a package in step 1. Then you build it, and the step fails as expected. It complains and says: No, the hash is in fact "B". Now you have built a "B" and a failing result as you expect. But now you do step 2 - and now assume that you put hash "C" in the code in that step. C is something that is already present from somewhere else locally or can be substituted for. In this case, the build in step 2 will still succeed - even though the hash is **not** correct.

What you really need to do is to check those "B" hashes from step 1, aka those that nix-build told you about as the actual result. This is a lot of work manually. But, this is exactly what fod-oracle (mentioned earlier) is about - it checks FODs by rebuilding them and comparing the hashes. It basically does step 1 for you. Without a step 2 required.
