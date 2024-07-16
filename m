From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stp: fix setuptools dependency
Date: Tue, 16 Jul 2024 11:49:02 +0000
Message-ID: <327037.rc1679251706@nixpkgs.nixlore.dev>
In-Reply-To: <327037.patch.6be4dbd223c2@nixpkgs.nixlore.dev>
References: <327037@nixpkgs.nixlore.dev> <327037.patch.6be4dbd223c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327037#discussion_r1679251706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/stp/default.nix b/pkgs/applications/science/logic/stp/default.nix
> @@ -1,21 +1,39 @@
> [...]
>      # Fix missing type declaration
>      # due to undeterminisitic compilation
>      # of circularly dependent headers
>      ./stdint.patch
> +
> +    # Python 3.12+ compatibility for build
> +    (fetchpatch {
> +      url = "https://github.com/stp/stp/commit/23a6af263dd41259d3430aadee15ba41883c27ba.patch";

```suggestion
      url = "https://github.com/stp/stp/commit/fb185479e760b6ff163512cb6c30ac9561aadc0e.patch";
```
that is the hash that landet in master. Please verify our hash.
