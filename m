From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-cola
Date: Sat, 20 Jul 2024 15:22:00 +0000
Message-ID: <325804.c2241182994@nixpkgs.nixlore.dev>
In-Reply-To: <325804@nixpkgs.nixlore.dev>
References: <325804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325804#issuecomment-2241182994
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to workaround this problem by overriding the python version to be 3.11 instead of 3.12:

```
(pkgs.git-cola.override { python3Packages = pkgs.python311.pkgs; })
```

The proper patch (https://github.com/NixOS/nixpkgs/pull/325893) is already in staging-next (https://github.com/NixOS/nixpkgs/pull/328673), so it shouldn't be too long before it lands on master and nixpkgs-unstable.
