From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sat, 27 Apr 2024 15:44:57 +0000
Message-ID: <296769.c2080938552@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2080938552
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But what happens if I try to instantiate this package within a package set that doesn't have a `postgresql_14` attribute?

I would prefer something like either

 - a separate `package.nix` and `deps.nix`
 -  a `package.nix` with
    ```nix
    {
       function = ...;
       dep-defaults = ...;
    }
    ```

for a bit more of a by-construction guarantee the package function stands alone without the defaults.
