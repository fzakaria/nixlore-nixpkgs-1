From: "loic-roux-404" <loic-roux-404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rek2: fix bugs caused by upstream changes
Date: Sat, 21 Sep 2024 20:58:25 +0000
Message-ID: <342757.c2365317825@nixpkgs.nixlore.dev>
In-Reply-To: <342757@nixpkgs.nixlore.dev>
References: <342757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342757#issuecomment-2365317825
X-GitHub-Login: loic-roux-404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to do the same thing on etcd.

Maybe it should be better to have the correct tags from rancher docker hub images instead of this precise tag

```
"Pulling image index.docker.io/rancher/hardened-etcd:v3.5.13-k3s1-build20240910-build20240418"
```

inside https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/rke2/builder.nix we have an hardcoded build20240418, removing it gonna do the job.
