From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 02:25:09 +0000
Message-ID: <397604.c2795685159@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2795685159
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BirdeeHub/testBinWrapper

Hey everyone.

I made a repo with makeBinaryWrapper separate from nixpkgs for testing purposes for people.

If you try to pull from the new branch, EVERYTHING will build from source because makeBinaryWrapper is used everywhere.

So, you can import this with

```nix
inputs = {
  makeBinWrapper.url = "github:BirdeeHub/testBinWrapper";
  makeBinWrapper.flake = false;
};
```

or with fetchGit

and then

```nix
makeBinaryWrapper = pkgs.callPackage inputs.makeBinWrapper {};
```

and put that in nativeBuildInputs of the package you wish to test instead.

That way you only rebuild the packages you intend to test and not every single thing ever.
