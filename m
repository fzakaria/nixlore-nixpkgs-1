From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Thu, 06 Jun 2024 04:13:42 +0000
Message-ID: <316934.c2151377163@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2151377163
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe expose a union-like option, with four alternatives:
> [...]
> Do we have any precedent for that sort of thing? Does it work? Is it too complex/overengineering? RFC42 and https://github.com/NixOS/nixpkgs/issues/51630 discuss this in a wider sense.

I had a think through this some more.

I think introducing a union-like option (`default`, `additions`, `deletions`, `list`) would take us further from a declarative model, and be pretty complex.

I get the impression that most are happy with the status quo of overriding upstream's defaults, and many prefer it. Thus it's not worth complicating things. For those that want more control (or to use upstream's defaults), they can set to null, or use `lib.mkForce`.

Next steps:

* [x] I close this PR.
* [x] We continue to maintain a NixOS-recommended suite, which has essentially worked for us.
* [ ] When I get more time, maybe I'll re-open https://github.com/NixOS/nixpkgs/pull/316896 to guard that with an option, at least.
* [x] I raise a PR to apply https://github.com/SuperSandro2000/nixpkgs/commit/02c08fcc8355c02b639cfc81a5be779aa466f8db . https://github.com/NixOS/nixpkgs/pull/318185
* [x] I add a NixOS test for the `= null` case. https://github.com/NixOS/nixpkgs/pull/317745

Please comment and/or re-open if you think otherwise! :)

For posterity/fun, some resources I found re the difference of opinions re algorithm selection (which I don't hold strong opinions on):
* NIST P curves: https://safecurves.cr.yp.to/ (response [1](https://crypto.stackexchange.com/a/93521) [2](https://crypto.stackexchange.com/questions/12898/is-there-a-feasible-method-by-which-nist-ecc-curves-over-prime-fields-could-be-i/12917#12917) [3](https://satoshinichi.gitlab.io/b/safecurves-scare.html))
* MACs: [1](https://lists.mindrot.org/pipermail/openssh-unix-dev/2012-April/030385.html), [2](https://unix.stackexchange.com/questions/734243/how-to-disable-weak-hmac-algorithms-not-found-in-ssh-config-or-sshd-config-file)
