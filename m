From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulseeffects-legacy
Date: Sun, 12 Jan 2025 09:52:41 +0000
Message-ID: <372240.c2585665486@nixpkgs.nixlore.dev>
In-Reply-To: <372240@nixpkgs.nixlore.dev>
References: <372240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372240#issuecomment-2585665486
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finished the bisection:

> There are only 'skip'ped commits left to test.
> The first bad commit could be any of:
> 3aeb9755e933c27809782891cfbed1660894123e
> 768e2ecc820ec403f9708e4fc0cd78691da2afb4
> We cannot bisect more!

These 2 commits are the change to bump boost to 1.8.6. 3aeb9755e933c27809782891cfbed1660894123e does the actual bump, while 768e2ecc820ec403f9708e4fc0cd78691da2afb4 is the merge commit.

  git bisect
```
# status: waiting for both good and bad commits
# good: [585f76290ed66a3fdc5aae0933b73f9fd3dca7e3] zenoh: disable all tests (#367608)
git bisect good 585f76290ed66a3fdc5aae0933b73f9fd3dca7e3
# status: waiting for bad commit, 1 good commit known
# bad: [fc9c33366b98237cc759cdd90ef6058f5a1cb9dd] staging-next 2024-12-04 (#361878)
git bisect bad fc9c33366b98237cc759cdd90ef6058f5a1cb9dd
# skip: [08fd6ab411d432359c91da38b213357cc7e876e1] cargo-auditable: 0.6.2 -> 0.6.5 (#355792)
git bisect skip 08fd6ab411d432359c91da38b213357cc7e876e1
# bad: [f1fb86cc6f9ce7ff346cd061d22343955aea449a] haskellPackages.HsOpenSSL: work around -Werror failures
git bisect bad f1fb86cc6f9ce7ff346cd061d22343955aea449a
# skip: [1d6870f81e420bd7e54c73ecee22164236bd799a] postgresql: add ldapSupport option
git bisect skip 1d6870f81e420bd7e54c73ecee22164236bd799a
# skip: [b16182487892f0d62c057907eee4e5dbde3de81f] gpgme: 1.23.2 -> 1.24.0 (#354635)
git bisect skip b16182487892f0d62c057907eee4e5dbde3de81f
# good: [926794941f92c8377edd9e5509c8e6db727387d3] python313Packages.patsy: 0.5.6 -> 1.0.1
git bisect good 926794941f92c8377edd9e5509c8e6db727387d3
# bad: [768e2ecc820ec403f9708e4fc0cd78691da2afb4] [staging] boost: 1.81 -> 1.86 (#356102)
git bisect bad 768e2ecc820ec403f9708e4fc0cd78691da2afb4
# good: [0c6e6d27815aaba33b1c7cfeb1646ad26f8fd310] Merge master into staging-next
git bisect good 0c6e6d27815aaba33b1c7cfeb1646ad26f8fd310
# skip: [6b97db7cecf680a83fac4cca687d6886662894d8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2024.03.11.00 -> 2024.11.18.00, refactor (#356219)
git bisect skip 6b97db7cecf680a83fac4cca687d6886662894d8
# good: [593f78887a31e513b07aa0bd0a3edb2b74d4e3aa] folly: reorder attributes
git bisect good 593f78887a31e513b07aa0bd0a3edb2b74d4e3aa
# good: [3f4e898d0a359a2847aff3145bb81a8d4147f245] fizz: set `__darwinAllowLocalNetworking`
git bisect good 3f4e898d0a359a2847aff3145bb81a8d4147f245
# skip: [a9681578625dce897e59be5c2eaca44943cd46bb] zxing-cpp: c++20 for char8_t (#355615)
git bisect skip a9681578625dce897e59be5c2eaca44943cd46bb
# good: [dbb5591b5b267339ac46448b1096f0d457c237b6] fizz: split outputs
git bisect good dbb5591b5b267339ac46448b1096f0d457c237b6
# good: [14410cc8dca87ea0131afce4acce49c4a0d714eb] watchman: use `refs/tags/`
git bisect good 14410cc8dca87ea0131afce4acce49c4a0d714eb
# skip: [4e9d1421f38586a054ea4299a68f698240bc1753] gss: use autoreconfHook (#354903)
git bisect skip 4e9d1421f38586a054ea4299a68f698240bc1753
# good: [4c81eb765194611cc142b392a53b2f4cf58445e7] lib/systems: use a shell script for native `emulator`
git bisect good 4c81eb765194611cc142b392a53b2f4cf58445e7
# skip: [bc601c3cfe4417944db001760cb8f71f76f63544] mjpegtools: fix clang-19 by removing dead code (#355618)
git bisect skip bc601c3cfe4417944db001760cb8f71f76f63544
# good: [bef4ee7e648dc1565f92fc1993e264833fd8b1af] libsystemtap: 5.1 -> 5.2
git bisect good bef4ee7e648dc1565f92fc1993e264833fd8b1af
# skip: [5cc39d9add3f42230bf00fa005b2e5bc0fc2a07b] xsimd: reduce precision to fix asin test (#354908)
git bisect skip 5cc39d9add3f42230bf00fa005b2e5bc0fc2a07b
# skip: [08c9f9ce3ff585744862ae4f59a03864f6c1147d] qt6.qtquick3d: fix clang-19 with upstream patch (#355238)
git bisect skip 08c9f9ce3ff585744862ae4f59a03864f6c1147d
# good: [00f5f8bc5d2660e027a33182760a4de001bc678b] aws-c-mqtt: 0.10.5 -> 0.11.0
git bisect good 00f5f8bc5d2660e027a33182760a4de001bc678b
# skip: [028069d767cca4ef0b8a469289e30f1aecacd945] darwin: remove -arch from cc/ld wrapper
git bisect skip 028069d767cca4ef0b8a469289e30f1aecacd945
# good: [1bdb3ae924c76fd754ce032887528162ee50ffe8] Merge staging-next into staging
git bisect good 1bdb3ae924c76fd754ce032887528162ee50ffe8
# good: [ba13987d314205c555e81473f6d5ca44ee7f0916] vtk: disable function pointer warnings on GCC too (#358020)
git bisect good ba13987d314205c555e81473f6d5ca44ee7f0916
# good: [7e426500d68aedca84361f74596cd4f4b3675065] qt5: 5.15.15 -> 5.15.16, 5.15.17 -> 5.15.18
git bisect good 7e426500d68aedca84361f74596cd4f4b3675065
# good: [48513a6a02950f7269a047d7fd2e77d0c4191c84] Merge remote-tracking branch 'origin/staging-next' into staging
git bisect good 48513a6a02950f7269a047d7fd2e77d0c4191c84
# skip: [3aeb9755e933c27809782891cfbed1660894123e] boost: 1.81 -> 1.86
git bisect skip 3aeb9755e933c27809782891cfbed1660894123e
# only skipped commits left to test
# possible first bad commit: [768e2ecc820ec403f9708e4fc0cd78691da2afb4] [staging] boost: 1.81 -> 1.86 (#356102)
# possible first bad commit: [3aeb9755e933c27809782891cfbed1660894123e] boost: 1.81 -> 1.86
```
