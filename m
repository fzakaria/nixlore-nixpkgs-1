From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goutline: init at 1.0.1
Date: Tue, 20 Aug 2024 02:41:52 +0000
Message-ID: <334258.rc1722614990@nixpkgs.nixlore.dev>
In-Reply-To: <334258.patch.de6684843215@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev> <334258.patch.de6684843215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258#discussion_r1722614990
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goutline/package.nix b/pkgs/by-name/go/goutline/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "goutline";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "1pkg";
> +    repo = pname;

```suggestion
    repo = "goutline";
```

Folks tend to [recommend against](https://github.com/nix-community/nixpkgs-lint/issues/21#issuecomment-1617442720) using `pname` as the repo name for `src` because changing the package's name probably should not change the package's source code (there are legitimate reasons for overriding the package name).
