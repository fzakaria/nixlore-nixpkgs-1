From: "RANKSHANK" <RANKSHANK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 29 Feb 2024 01:23:26 +0000
Message-ID: <282377.c1970209597@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1970209597
X-GitHub-Login: RANKSHANK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up this causes a silent error instead of triggering the assert message added in #291946 so you end up with something along the lines of
```
error: builder for '/nix/store/z5gbgnp0bs6vnmdv9f91r6ydcfqkh8q8-etc.drv' failed with exit code 1;
       last 1 log lines:
> ln: failed to create symbolic link '/nix/store/x5n02zhb72mz73pzq7lhk59lqx7h01mk-etc/etc/pipewire/pipewire.d': Permission denied
```

I wrote a test flake that just enables pipewire and creates a file at /etc/pipewire and that successfully triggers the assert message so I'm not sure what could be causing it to be skipped

**Edit: Looks like my test flake was pulling from nixpkgs-unstable and my system from nixos-unstable, keeping this comment in case others have the same issue**
