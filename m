From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multivnc: init at 2.8.1
Date: Wed, 06 Nov 2024 01:50:53 +0000
Message-ID: <353877.rc1830290319@nixpkgs.nixlore.dev>
In-Reply-To: <353877.patch.c387142f8cf2@nixpkgs.nixlore.dev>
References: <353877@nixpkgs.nixlore.dev> <353877.patch.c387142f8cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353877#discussion_r1830290319
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +  patches = [
> +    ./nixpkgs.patch
> +    (fetchpatch {
> +      url = "https://github.com/bk138/multivnc/commit/002ba7f6b5b88dac3da5c08f99be1f237dcde904.patch";
> +      hash = "sha256-Qnk7RrUaw9jsaNTbzYqsH0LU8ivT9xX2jfxrES82ArE=";
> +    })

```suggestion
    # remove part of vendored libraries that can be provided by Nixpkgs
    ./nixpkgs.patch
    
    # silences a compiler warning
    (fetchpatch {
      url = "https://github.com/bk138/multivnc/commit/002ba7f6b5b88dac3da5c08f99be1f237dcde904.patch";
      hash = "sha256-Qnk7RrUaw9jsaNTbzYqsH0LU8ivT9xX2jfxrES82ArE=";
    })
```
