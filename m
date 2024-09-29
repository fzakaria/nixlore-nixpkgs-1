From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: fix build on `x86_64-darwin`
Date: Sun, 29 Sep 2024 10:50:19 +0000
Message-ID: <344906.c2381308736@nixpkgs.nixlore.dev>
In-Reply-To: <344906@nixpkgs.nixlore.dev>
References: <344906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344906#issuecomment-2381308736
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should gate the tests behind a linux check, if that's the case.

Currently it is:
```nix
{
  passthru.tests = {
    inherit (nixosTests) osrm-backend;
  };
}
```

I see most of the other packages using the same norm, should there instead be a `treewide` PR running these tests only on Linux?
