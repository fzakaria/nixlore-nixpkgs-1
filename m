From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 267 -> 269
Date: Sat, 25 May 2024 21:39:38 +0000
Message-ID: <314683.c2131492278@nixpkgs.nixlore.dev>
In-Reply-To: <314683@nixpkgs.nixlore.dev>
References: <314683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314683#issuecomment-2131492278
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`diffoscope` assumes that running `7z` returns version in a second word:

```
def sevenz_version():
    try:
        out = subprocess.check_output(["7z"])
    except subprocess.CalledProcessError as e:
        out = e.output
    return out.decode("UTF-8").split()[1].strip()
```

But in `nixpkgs` we have an old `7z` that does it in third word:

```
7z | head -n2

7-Zip [64] 17.05 : Copyright (c) 1999-2021 Igor Pavlov : 2017-08-28
```
