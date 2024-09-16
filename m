From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc7, gcc7Stdenv, gfortran7: remove old implementation
Date: Mon, 16 Sep 2024 10:05:08 +0000
Message-ID: <342242.c2352491707@nixpkgs.nixlore.dev>
In-Reply-To: <342242@nixpkgs.nixlore.dev>
References: <342242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342242#issuecomment-2352491707
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need `cuda` changes:

```
1|   gccMajorVersion = nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
           12|   cudaStdenv = stdenvAdapters.useLibsFrom stdenv pkgs."gcc${gccMajorVersion}Stdenv";
             |                                                  ^
           13|   passthruExtra = {
       Did you mean one of gcc8Stdenv, gcc9Stdenv, gccStdenv, gcc10Stdenv or gcc11Stdenv?
```
