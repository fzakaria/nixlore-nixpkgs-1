From: "master-hax" <master-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Mon, 15 Dec 2025 00:50:03 +0000
Message-ID: <423262.c3652479302@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3652479302
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i cloned nixpkgs using the command described above:
```
git clone --filter=blob:none https://github.com/NixOS/nixpkgs.git
```
this ended up being ~1.4 gigs download and ~1.9 gigs after unpacking.

i noticed that this command persistently sets the `blob:none` filter on the remote. for development, i added my github fork as the "origin" remote while having the main repo as the "upstream" remote, both with the filter. here are the commands i used after cloning to add my fork as a second remote:

```
git remote rename origin upstream
git remote set-url --push upstream DISABLED
git remote add origin https://github.com/master-hax/nixpkgs.git
git remote set-url --push origin git@github.com:master-hax/nixpkgs.git
git config remote.upstream.partialclonefilter blob:none
```

now, the output of `git remote -v`
```
origin	https://github.com/master-hax/nixpkgs.git (fetch) [blob:none]
origin	git@github.com:master-hax/nixpkgs.git (push)
upstream	https://github.com/NixOS/nixpkgs.git (fetch) [blob:none]
upstream	DISABLED (push)
```
