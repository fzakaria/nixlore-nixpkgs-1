From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hledger-web: fix access control option
Date: Sun, 31 Mar 2024 05:22:07 +0000
Message-ID: <299460.c2028559729@nixpkgs.nixlore.dev>
In-Reply-To: <299460@nixpkgs.nixlore.dev>
References: <299460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299460#issuecomment-2028559729
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test currently fails for me, is this related?

I'm sorry. It turns out that I did not fully understand the upstream changes. So I made some wrong changes to the module. The module passes `--allow=view,edit` to `hledger-web`, causing the test to fail. I personally only use `view` permission so I did not realize the mistake.

The UX of permission has been changed a lot, as follows:

* `--allow=view` means `--capabilities=view`
* `--allow=add` means `--capabilities=view,add`
* `--allow=edit` means `--capabilities=view,add,edit`
* `--allow=sandstorm` means capabilities(permissions) from `X-Sandstorm-Permissions` header.

I updated the PR to <https://github.com/NixOS/nixpkgs/commit/484c1c1ff8bfc6d61244bbb25ab32a391c515959>, in which I refactored the module to match the upstream change, and also updated the tests and release notes, and rebase to current master.

Now the test should pass.
```
$ nix build github:nixos/nixpkgs/pull/299460/head#nixosTests.hledger-web --print-out-paths
/nix/store/mac40jiixky1vmm3px6ys3s2zm2vpanh-vm-test-run-hledger-web
```
Could you please review the PR again? @erictapen @marijanp
