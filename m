From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Fri, 19 Jan 2024 15:55:16 +0000
Message-ID: <281858.c1900672656@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900672656
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now switching back to 18.2.0, as that upgrade is separate. Will notify here when it's done.

It's working.

But the ofborg eval failed:

https://gist.github.com/GrahamcOfBorg/8b4e2ab113b7b1f5b634299c41402fea

```
       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "requests_oauthlib" at /var/lib/ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/development/python-modules/kubernetes/18.nix:13, did you mean "requests-oauthlib"?'
```

I can see in

```
pkgs/top-level/python-aliases.nix:  requests_oauthlib = requests-oauthlib; # added 2022-02-12
```

How comes this alias seems to work in my local build, but not for ofborg?
