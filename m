From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromBitbucket: url escape rev
Date: Wed, 23 Jul 2025 17:19:54 +0000
Message-ID: <386460.rc2226211033@nixpkgs.nixlore.dev>
In-Reply-To: <386460.patch.c9767c2b52c3@nixpkgs.nixlore.dev>
References: <386460@nixpkgs.nixlore.dev> <386460.patch.c9767c2b52c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386460#discussion_r2226211033
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -701,7 +701,9 @@ with pkgs;
>  
>    fetchFromGitHub = callPackage ../build-support/fetchgithub { };
>  
> -  fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
> +  fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { } // {
> +    tests = pkgs.tests.fetchFromBitbucket;
> +  };

```suggestion
  fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
```

This doesn't work:

```
error: the expression selected by the selection path 'fetchFromBitbucket.tests' should be a set but is a function
```
