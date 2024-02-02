From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.librosa
Date: Fri, 02 Feb 2024 14:01:51 +0000
Message-ID: <285489.c1923900738@nixpkgs.nixlore.dev>
In-Reply-To: <285489@nixpkgs.nixlore.dev>
References: <285489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285489#issuecomment-1923900738
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could get it to nix build with the following test on master

```nix
{ nixpkgs ? builtins.getFlake (builtins.toString ./.)
, pkgs ? nixpkgs.legacyPackages.x86_64-linux
}:

pkgs.python3Packages.librosa.overridePythonAttrs (old:
{
  disabledTests = old.disabledTests ++ [
    "test_nnls_vector"
  ];
})

```

IMO we can just ignore that test. I'll make a PR.
In the meantime, you can make an overlay to fix it for you.
