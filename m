From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromBitbucket: url escape rev
Date: Sun, 02 Mar 2025 20:34:33 +0000
Message-ID: <386460.c2692894908@nixpkgs.nixlore.dev>
In-Reply-To: <386460@nixpkgs.nixlore.dev>
References: <386460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386460#issuecomment-2692894908
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the tests with `lib.strings.escapeURL` applied to the rev attr (10ac9838aaac8971edd26cad9eb5a5fc7c582c69).

```
> nix-build -E 'with import ./. {}; fetchFromBitbucket.tests.withEncodedWhitespace'
this derivation will be built:
  /nix/store/dcl0j4dkv47kfmfdkmarqrli4yh2zin0-withWhitespace-salted-yywqsllrdhaq.drv
building '/nix/store/dcl0j4dkv47kfmfdkmarqrli4yh2zin0-withWhitespace-salted-yywqsllrdhaq.drv'...

trying https://bitbucket.org/tetov/fetchbitbucket_tester/get/tag%2520with%2520encoded%2520spaces.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   287  100   287    0     0    400      0 --:--:-- --:--:-- --:--:--   400
unpacking source archive /build/tag%2520with%2520encoded%2520spaces.tar.gz
/nix/store/3mhi4blgzx5dyhvd20j7vzmbz09nzy7p-withWhitespace-salted-yywqsllrdhaq
[21:27] > nix-build -E 'with import ./. {}; fetchFromBitbucket.tests.withoutWhitespace'
this derivation will be built:
  /nix/store/306hzlymlzx2qsy42bixma293qhg70kg-withoutWhitespace-salted-rssy89xpszzl.drv
building '/nix/store/306hzlymlzx2qsy42bixma293qhg70kg-withoutWhitespace-salted-rssy89xpszzl.drv'...

trying https://bitbucket.org/tetov/fetchbitbucket_tester/get/main.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   330  100   330    0     0    468      0 --:--:-- --:--:-- --:--:--   468
unpacking source archive /build/main.tar.gz
/nix/store/zr33d6jm44191agvyiwl429jw5kyb0xg-withoutWhitespace-salted-rssy89xpszzl
```
