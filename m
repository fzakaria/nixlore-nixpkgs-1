From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Tue, 31 Dec 2024 18:48:54 +0000
Message-ID: <311181.c2566657208@nixpkgs.nixlore.dev>
In-Reply-To: <311181@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#issuecomment-2566657208
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [e.g.](https://hydra.nixos.org/build/283284731)

This is due to `BindReadOnlyPaths=` to non-existing Git repositories:
```
machine # [   18.093339] (ox-httpd)[1492]: public-inbox-httpd.service: Failed to set up mount namespacing: /var/lib/gitolite/repositories/user/repo1.git: No such file or directory
machine # [   18.095725] (ox-httpd)[1492]: public-inbox-httpd.service: Failed at step NAMESPACE spawning /nix/store/58ywrdv08k1gjahcx9plv2makzk1kqjq-perl5.40.0-public-inbox-1.9.0/bin/public-inbox-httpd: No such file or directory
```
So https://github.com/NixOS/nixpkgs/pull/308740 was merged with a failing test, and now there is no trace of this unless diving into hydra logs? That's quite unfortunate.
This PR configures `gitolite` in the test to avoid this error.
