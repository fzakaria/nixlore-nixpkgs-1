From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 08 Jan 2025 13:51:40 +0000
Message-ID: <360893.c2577722576@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2577722576
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I moved it was because [nix-vet complained](https://github.com/NixOS/nixpkgs/actions/runs/12643378633/job/35229270728).
It looks like nixpkgs wants to migrate everything to by-name eventually and new packages outside of it are discouraged.

By telling CMake I meant the two lines
```
      "-DHIPCC_COMPILER=${finalAttrs.rocmMerged}/bin/hipcc"
      "-DROCM_PATH=${finalAttrs.rocmMerged}"
```
which seem to be the variables it looks up.

Marking it as `broken = lib.versionOlder ...` sounds good, gonna do that.

I'm gonna refactor the tests as `runner` and then `sycl`, `rt` and etc. and see what ofBorg thinks of those.
