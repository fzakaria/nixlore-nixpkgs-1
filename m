From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: papis
Date: Mon, 25 Mar 2024 11:11:51 +0000
Message-ID: <298051.c2017759455@nixpkgs.nixlore.dev>
In-Reply-To: <298051@nixpkgs.nixlore.dev>
References: <298051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298051#issuecomment-2017759455
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the problem looks wider than the papis derivation, I disabled the
problematic test temporarily:
```nix
papis = prev.papis.overrideAttrs (
  old: {
    disabledTests = prev.papis.disabledTests ++ ["test_get_configuration"];
  }
);
```
With this overlay the build succeeds.
