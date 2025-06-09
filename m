From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] style50: init at 2.10.4
Date: Mon, 09 Jun 2025 13:28:06 +0000
Message-ID: <412428.rc2135725671@nixpkgs.nixlore.dev>
In-Reply-To: <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
References: <412428@nixpkgs.nixlore.dev> <412428.patch.4512fb86b894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412428#discussion_r2135725671
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/style50/package.nix b/pkgs/by-name/st/style50/package.nix
> @@ -0,0 +1,62 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  libclang,
> +  icdiff,

```suggestion
```

https://github.com/cs50/style50/blob/5085f740cbad3dc7fcb0d61011ddab0d7981f9b7/style50/_api.py#L17

`icdiff` is used as a python module. It should come from `with python3Packages;` directly. Adding it here escapes `with`.
