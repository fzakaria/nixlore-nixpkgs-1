From: "crumohr" <crumohr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rek2: fix bugs caused by upstream changes
Date: Fri, 27 Sep 2024 13:43:15 +0000
Message-ID: <342757.c2379319446@nixpkgs.nixlore.dev>
In-Reply-To: <342757@nixpkgs.nixlore.dev>
References: <342757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342757#issuecomment-2379319446
X-GitHub-Login: crumohr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you have to do the same thing on etcd.
> 
> Maybe it should be better to have the correct tags from rancher docker hub images instead of this precise tag
> 
> ```
> "Pulling image index.docker.io/rancher/hardened-etcd:v3.5.13-k3s1-build20240910-build20240418"
> ```
> 
> inside https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/rke2/builder.nix we have an hardcoded build20240418, removing it gonna do the job.

@loic-roux-404:

I created a new PR https://github.com/NixOS/nixpkgs/pull/344692 that removes this hardcoded value in `builder.nix` and instead gets it from the RKE2 repo [here](https://github.com/rancher/rke2/blob/6ce4e629bbb06cf19161eae9d32c20445523b444/scripts/build-binary#L33).

@mogeko:

Tank you for your efforts getting RKE2 to work! But I'd say we can close this PR and focus on the other.
