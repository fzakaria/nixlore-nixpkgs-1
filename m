From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Wed, 13 Mar 2024 16:43:49 +0000
Message-ID: <293730.rc1523601111@nixpkgs.nixlore.dev>
In-Reply-To: <293730.patch.62232e8d7eab@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev> <293730.patch.62232e8d7eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#discussion_r1523601111
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +        };
> +      }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
> +
> +      uosLicense = requireFile {
> +        name = "license.tar.gz";
> +        url = "https://www.uniontech.com";
> +        sha256 = "53760079c1a5b58f2fa3d5effe1ed35239590b288841d812229ef4e55b2dbd69";
> +      };

```suggestion
      inherit uosLicense;
```
... coupled with the changes above.
