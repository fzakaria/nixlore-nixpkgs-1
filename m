From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 0-unstable-2024-07-24
Date: Sun, 01 Dec 2024 20:44:49 +0000
Message-ID: <329566.rc1865010128@nixpkgs.nixlore.dev>
In-Reply-To: <329566.patch.aeaf3c0cecb0@nixpkgs.nixlore.dev>
References: <329566@nixpkgs.nixlore.dev> <329566.patch.aeaf3c0cecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329566#discussion_r1865010128
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "udem-dlteam";
> +    repo = "pnut";
> +    rev = "f30d6fda77339ae57f480c0086660a01fde003f6";
> +    hash = "sha256-UQ+6MbTrxMgL5h2kK19X5wxhFQ3FSBvtCWA/RQw8CvU=";
> +  };
> +
> +  doCheck = false; # test suite missing cc.sh and not failing on error

Seems like we can enable tests like this:

```suggestion
  doCheck = true;
  checkTarget = "test-sh";
```

Those seem to work for me, and there are also some more options, see:

https://github.com/udem-dlteam/pnut/blob/44ddd5e976a826aa6e974d8a35f6bd440aea1888/Makefile#L62-L72

Maybe the other tests can conditionally be enabled depending on the current system? `checkTarget` can also be a list.
