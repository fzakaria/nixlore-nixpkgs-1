From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2pd-tools: init at 2.56.0
Date: Sat, 08 Mar 2025 20:54:56 +0000
Message-ID: <387286.rc1986153353@nixpkgs.nixlore.dev>
In-Reply-To: <387286.patch.86ced763827c@nixpkgs.nixlore.dev>
References: <387286@nixpkgs.nixlore.dev> <387286.patch.86ced763827c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387286#discussion_r1986153353
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i2/i2pd-tools/package.nix b/pkgs/by-name/i2/i2pd-tools/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = pkgs.fetchgit {
> +      url = "https://github.com/PurpleI2P/i2pd-tools.git";
> +    hash = "sha256-mmCs8AHHKhx1/rDp/Vc1p2W3pufoTa4FcJyJwD919zw=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = with pkgs; [ zlib.dev openssl.dev boost.dev ];

```suggestion
  buildInputs = [ zlib openssl boost ];
```
You also need to import the library individually
