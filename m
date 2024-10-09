From: "erikeah" <erikeah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Wed, 09 Oct 2024 05:59:45 +0000
Message-ID: <347089.c2401382031@nixpkgs.nixlore.dev>
In-Reply-To: <347089@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#issuecomment-2401382031
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM.
> 
> Result of `nixpkgs-review pr 347089` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package built:
> 
> 
> I'd now like to be convinced that the package actually works as intended. Do you have a quick and easy way for us non-users to verify this or perhaps know another user who can easily verify that this works?

Of course, apart from the version check `nix run .#kamp -- --version` you could also use kamp with kakoune by checking out the branch and running:

```bash
nix run .#kakoune -- -e "$(nix run .#kamp -- init)"
```

Kakoune client should be attached now and command `kamp-connect` must be available by hitting semicolon.
