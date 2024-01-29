From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update i686-unknown-linux-gnu bootstrap-files
Date: Mon, 29 Jan 2024 10:52:54 +0000
Message-ID: <284542.c1914440451@nixpkgs.nixlore.dev>
In-Reply-To: <284542@nixpkgs.nixlore.dev>
References: <284542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284542#issuecomment-1914440451
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these two tests are racy against `dummy` file contents:


```
tests/add.sh:path1=$(nix-store --add ./dummy)

tests/check.sh:echo -n > ./dummy
tests/check.sh:echo 'Hello World' > ./dummy

tests/init.sh:echo 'Hello World' > ./dummy
```

I was fixed in a few commits a while ago: https://github.com/NixOS/nix/commit/02dd6bb610e55a009cd7a4c83639698d3a7acaa2, https://github.com/NixOS/nix/commit/08dcd22582d65e73f29df79b3765e76cea8f3314

And was backported to `2.3` branch in https://github.com/NixOS/nix/commit/0776aa11c9e5864e8666dc9dfa670b55e9d6764f 2 weeks ago. Next release should make the test less flaky.
