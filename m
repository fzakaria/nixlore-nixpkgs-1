From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.shapely: 2.0.6 -> 2.0.7
Date: Tue, 11 Mar 2025 07:35:58 +0000
Message-ID: <383474.c2712989705@nixpkgs.nixlore.dev>
In-Reply-To: <383474@nixpkgs.nixlore.dev>
References: <383474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383474#issuecomment-2712989705
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Code looks good. Apart the number of failed packages that would need checking, it's a 👍🏻 for me.
> 
> Btw, one feature request for [nix-utils](https://github.com/imincik/nix-utils). Currently, when I'm faced with that case, I copy paste the list of failing packages from the nixpkgs-review comment (or the json in my shell) and I create a packages.json to feed to hydra-build-status.py. It's already very handy !
> 
> It'd be even nicer to be able to give a nixpkgs-review comment url to hydra-build-status.py so that it does everything automatically : get the list of failed and succeeded packages and generate a comment describing the diff with master. WDYT about this idea?

I agree that having this process more automated can be helpful.

My current process is this:
* manually copy list of failed packages from nixpkgs-review report and paste it to the text file
* convert text file to json
```
cat packages.txt | jq -s --raw-input '. | split("\n")' > packages.json
``` 
* run `hydra-build-status.py`
```
./hydra-build-status.py -f ./packages.json
```
