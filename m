From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passage: unstable-2022-05-01 -> 1.7.4a2
Date: Mon, 09 Sep 2024 10:40:23 +0000
Message-ID: <339113.c2337764001@nixpkgs.nixlore.dev>
In-Reply-To: <339113@nixpkgs.nixlore.dev>
References: <339113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339113#issuecomment-2337764001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Sorry for not getting back earlier.

> I updated my commit. The hash was generated via

The approach is correct, you just picked the wrong URL: `fetchFromGitHub` uses the `.tar.gz` download, not the `.zip` one. Also, the tag doesn't have a `v` in front of the version.

If unsure, you can usually obtain the URL like this:

```
$ nix eval -f . passage.src.url
"https://github.com/FiloSottile/passage/archive/1.7.4a2.tar.gz"
```

from the root of a nixpkgs checkout.

However, usually it's easier to just set `hash` to `lib.fakeHash` and run `nix-build`, then Nix will determine the correct hash:

```
building '/nix/store/fzkc5nvp895k1qdlcppdz4ym9asrgy42-source.drv'...

trying https://github.com/FiloSottile/passage/archive/1.7.4a2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 19537    0 19537    0     0  30309      0 --:--:-- --:--:-- --:--:-- 30309
unpacking source archive /build/1.7.4a2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/fzkc5nvp895k1qdlcppdz4ym9asrgy42-source.drv':
        likely URL: https://github.com/FiloSottile/passage/archive/1.7.4a2.tar.gz
         specified: sha256-RBurbnEuYVtjMtqfELzT4NXWHRHEsfa0lFvkDLMttCg=
            got:    sha256-tGHJFzDc2K117r5EMFdKsfw/+EpdZ0qzaExt+RGI4qo=
error: 1 dependencies of derivation '/nix/store/7nrslbldxgbrjliq2f884hyn78zyzb5f-passage-1.7.4a2.drv' failed to build
```

The approach here is called TOFU (trust on first use), you trust that the initial download is correct and after that you ensure that everybody else can reproduce the same result by specifying the content hash of the tarball.

Nothing to be done from your end though, I already force-pushed a fix to your branch.
