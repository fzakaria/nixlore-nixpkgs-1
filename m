From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: restrict access to dmesg
Date: Tue, 11 Jun 2024 09:37:44 +0000
Message-ID: <316161.r2109909273@nixpkgs.nixlore.dev>
In-Reply-To: <316161@nixpkgs.nixlore.dev>
References: <316161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316161#pullrequestreview-2109909273
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good in principle.

common-config.nix advises:

```
# WARNING/NOTE: whenever you want to add an option here you need to either
# * mark it as an optional one with `option`,
# * or make sure it works for all the versions in nixpkgs,
# * or check for which kernel versions it will work (using kernel
#   changelog, google or whatever) and mark it with `whenOlder` or
#   `whenAtLeast`.
# Then do test your change by building all the kernels (or at least
# their configs) in Nixpkgs or else you will guarantee lots and lots
# of pain to users trying to switch to an older kernel because of some
# hardware problems with a new one.
```

Thoughts on how this applies to this PR?

Also, should this PR target `staging` rather than `master`, in light of `rebuild-linux: 2501-5000`?
