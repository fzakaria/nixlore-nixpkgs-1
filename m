From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qt-jdenticon: 0.3.0 -> 0.3.1
Date: Sat, 28 Dec 2024 01:20:22 +0000
Message-ID: <368687.c2564127919@nixpkgs.nixlore.dev>
In-Reply-To: <368687@nixpkgs.nixlore.dev>
References: <368687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368687#issuecomment-2564127919
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that it builds successfully by:

``` sh
nix-build -E 'with import ./. {}; qt6Packages.qt-jdenticon'
```

`/nix/store/dn006anly7gphmhq18ixy39w4bkhcfvx-qt-jdenticon-0.3.1`

And that identicons in `nheko` work just fine:

``` sh
nix-build -E 'with import ./. { config.permittedInsecurePackages=["olm-3.2.16"]; }; nheko'
result/bin/nheko
```

![2024-12-28 03-19-42](https://github.com/user-attachments/assets/29cf5400-17a3-4a06-a3c8-a863d045b5de)
