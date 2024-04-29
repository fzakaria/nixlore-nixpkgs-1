From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Mon, 29 Apr 2024 10:08:34 +0000
Message-ID: <306971.c2082342027@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#issuecomment-2082342027
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package, as is, only supports very basic inputs which isn't sufficient for my use case. I tried to enhance the package a bit by enabling building the fortran packages included in the repos CMakeLists.txt. However, after adding the `gfortran` compiler I find myself in trouble-land.

```
/nix/store/vj57s3h2za2qrfccrvc9b6i7s8mw3ndn-binutils-2.41/bin/ld: cannot find -lm: No such file or directory
/nix/store/vj57s3h2za2qrfccrvc9b6i7s8mw3ndn-binutils-2.41/bin/ld: cannot find -lm: No such file or directory
/nix/store/vj57s3h2za2qrfccrvc9b6i7s8mw3ndn-binutils-2.41/bin/ld: cannot find -lc: No such file or directory
```

I think that the fortran compiler comes with or uses a differnt version of glibc and it causes major trouble. Although I'm not giving up yet, I feel like I'm running against a wall with my set of nix skills. I'd be very thankful if anyone could provide ideas on how to tackle this.
