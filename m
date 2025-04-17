From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio-full: Installing android-studio-full with manual allowUnfreePredicate
Date: Thu, 17 Apr 2025 21:13:54 +0000
Message-ID: <399567.c2814034959@nixpkgs.nixlore.dev>
In-Reply-To: <399567@nixpkgs.nixlore.dev>
References: <399567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399567#issuecomment-2814034959
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use the following predicate to allow the installation of unfree packages whose names start with a particular prefix:

```
allowUnfreePredicate =
    pkg:
    let
      name = lib.getName pkg;
      prefixes = [
        "idea"
        "datagrip"
        "androidsdk"
        "android-sdk"
        "android-studio"
      ];
    in
    builtins.any (prefix: lib.strings.hasPrefix prefix name) prefixes;
```
