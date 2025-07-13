From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use HTTPS sources where possible
Date: Sun, 13 Jul 2025 01:46:52 +0000
Message-ID: <423837.c3066328773@nixpkgs.nixlore.dev>
In-Reply-To: <423837@nixpkgs.nixlore.dev>
References: <423837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423837#issuecomment-3066328773
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I apologize for the force push spam, but I tried to do this another way which makes it easier to test. I've split the PR into two logical commits, which can be used to check the HTTPS sources by "priming" them into the Nix store. This is done by using a fake hash in the first commit (54990b8ebeceaa61a507623513ffc6af03ab4ced) and then restoring the original hashes in the second commit (464f61e365324ca47c863c33c6d6e2acd8c26c2f).

If you look at the diff in aggregate, it should look exactly the same as before (I only modified URLs to use HTTPS). But individually, each commit is intended for a different purpose. Roughly speaking, I think it can be tested like this:

```
sudo nix-collect-garbage -d
git clone -b use-https-sources-when-possible https://github.com/jonhermansen/nixpkgs.git
cd nixpkgs
nixpkgs-review rev HEAD~1 # files will be downloaded here but fail to verify
nixpkgs-review rev HEAD # files retrieved via HTTPS should all be verified here, if not, bug
```

I'll also put together a list of the packages so that they can be rebuilt manually. I actually had some problems running nixpkgs-review, but I'll try the Github action again now.
