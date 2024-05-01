From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiff,libilbm: init at 0-unstable-2024-03-02
Date: Wed, 01 May 2024 14:51:06 +0000
Message-ID: <308273.rc1586381033@nixpkgs.nixlore.dev>
In-Reply-To: <308273.patch.71d8b8957344@nixpkgs.nixlore.dev>
References: <308273@nixpkgs.nixlore.dev> <308273.patch.71d8b8957344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308273#discussion_r1586381033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiff/package.nix b/pkgs/by-name/li/libiff/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = name;
> +    rev = "b5f542a83c824f26e0816770c9a17c22bd388606";
> +    sha256 = "sha256-Arh3Ihd5TWg5tdemodrxz2EDxh/hwz9b2/AvrTONFy8=";
> +  };
> +  patches = [
> +    # Disables building the iffjoin and iffpp binaries,
> +    # which require changes to build with nix.
> +    ./no-binary-builds.patch

Looks like the failure is due to `help2man` missing from native inputs:

```
checking for help2man... false
[…]
false --output=iffjoin.1 --no-info --name 'Joins an arbitrary number of IFF files into a single concatenation IFF file' --libtool ./iffjoin
```
