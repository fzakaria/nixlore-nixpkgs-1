From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tsm-client: Fix multi-value dsm.sys options
Date: Wed, 17 Jul 2024 15:42:30 +0000
Message-ID: <327748.c2233628117@nixpkgs.nixlore.dev>
In-Reply-To: <327748@nixpkgs.nixlore.dev>
References: <327748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327748#issuecomment-2233628117
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/blob/d95b1060ca298c62f56de90d0bf755c4c6b48e0a/nixos/README.md#module-updates

##### Reviewed points

- [x] changes are backward compatible
- [ ] ~~removed options are declared with `mkRemovedOptionModule`~~
- [ ] ~~changes that are not backward compatible are documented in release notes~~
- [x] module tests succeed on `x86-64`
- [x] options types are appropriate
- [x] options description is set
- [x] options example is provided
- [ ] ~~documentation affected by the changes is updated~~

##### Possible improvements

(none)

##### Comments

Thanks @lluchs for catching this -- apparently I didn't test all possible config value types in https://github.com/NixOS/nixpkgs/pull/253428 .  Now I did, and I can confirm: After applying the pull request at hand, values with a list, `true` and `null` all yield what is expected.

I approve this pull request.  I recommend it to be merged.  I also suggest it to be backported to stable NixOS via the backport label: Given that the fixed bug blocks evaluation of the system configuration, it should not cause any regressions.

(Note: I'm the maintainer of the `tsm-client` module)

##### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools
