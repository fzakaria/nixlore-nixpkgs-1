From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgssglue: 0.4 -> 0.9; build from source
Date: Fri, 26 Jul 2024 08:30:12 +0000
Message-ID: <330095.rc1692701826@nixpkgs.nixlore.dev>
In-Reply-To: <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
References: <330095@nixpkgs.nixlore.dev> <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330095#discussion_r1692701826
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -1,13 +1,36 @@
> [...]
> +    in
> +    fetchFromGitLab {
> +      domain = "salsa.debian.org";
> +      owner = "debian";
> +      repo = "libgssglue";
> +      rev = "tags/debian/${tag}";
> +      hash = "sha256-D+Us4wk0Fh4Idco8HKcF1EStcYyWWoUuXRshAQAgJtk=";
> +    };

Please use upstream source and not the debian mirror.
https://gitlab.com/gsasl/libgssglue

```suggestion
  src = fetchFromGitLab {
    owner = "gsasl";
    repo = "libgssglue";
    rev = "libgssglue${finalAttrs.version}";
    hash = "";
  };
```
