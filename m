From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] endlines: init at 1.9.2
Date: Sun, 10 Dec 2023 01:32:35 +0000
Message-ID: <271173.rc1421666296@nixpkgs.nixlore.dev>
In-Reply-To: <271173.patch.8f7b83c569e5@nixpkgs.nixlore.dev>
References: <271173@nixpkgs.nixlore.dev> <271173.patch.8f7b83c569e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271173#discussion_r1421666296
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endlines/package.nix b/pkgs/by-name/en/endlines/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "mdolidon";
> +    repo = "endlines";
> +    rev = finalAttrs.version;
> +    hash = "sha256-M0IyY/WXR8qv9/qx5G0pG3EKqMoZAP3fJTZ6sSSMMyQ=";
> +  };
> +
> +  postPatch = ''
> +    sed -i "s@/usr/local@$out@g" Makefile

```suggestion
    substituteInPlace Makefile \
      --replace "/usr/local" "$out"
```
