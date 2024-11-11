From: "kwaa" <kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: init at 0.2.0
Date: Mon, 11 Nov 2024 08:44:10 +0000
Message-ID: <354870.rc1836144953@nixpkgs.nixlore.dev>
In-Reply-To: <354870.patch.bb04b708e44a@nixpkgs.nixlore.dev>
References: <354870@nixpkgs.nixlore.dev> <354870.patch.bb04b708e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354870#discussion_r1836144953
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mergiraf";
> +  version = "0.2.0";
> +
> +  src = fetchzip {
> +    url = "https://codeberg.org/mergiraf/mergiraf/archive/v${version}.tar.gz";

```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "mergiraf";
    repo = "mergiraf";
    rev = "refs/tags/v${version}";
```

I think using `fetchFromGitea` would be better.
