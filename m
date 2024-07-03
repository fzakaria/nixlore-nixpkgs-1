From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Wed, 03 Jul 2024 16:34:31 +0000
Message-ID: <321056.rc1664472200@nixpkgs.nixlore.dev>
In-Reply-To: <321056.rc1663037641@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.rc1663037641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1664472200
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -0,0 +1,21 @@
> [...]
> +        rev = self.version;
> +        fetchSubmodules = true;
> +        hash = "sha256-ECDEyF16GwIKn1raG7J56HFMYk4G6ezwAG2BEy8hUZs=";
> +      };
> +    };
> +  in
> +    self;
> +}

Sorry, I think I worded my questions a bit poorly. What I meant to ask was:

- I can see why you would want to split the source fetchers off the package once they become large, but is there any merit to doing it preemptively?

- Avoiding `rec` is fair, but why use recursion within the `let` block? Wouldn't it be easier to both read and write (and possibly evaluate) something like this instead?

```nix
qmplay2 = 
  let
    version = "24.06.16";
  in
  {
    pname = "qmplay2";
    inherit version;

    src = fetchFromGitHub {
      owner = "zaps166";
      repo = "QMPlay2";
      rev = version;
      fetchSubmodules = true;
      hash = "sha256-ECDEyF16GwIKn1raG7J56HFMYk4G6ezwAG2BEy8hUZs=";
    };
  };
```
