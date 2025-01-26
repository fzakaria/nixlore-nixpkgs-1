From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: init at 0.1.213
Date: Sun, 26 Jan 2025 14:32:20 +0000
Message-ID: <372643.rc1929789542@nixpkgs.nixlore.dev>
In-Reply-To: <372643.patch.200775eb1153@nixpkgs.nixlore.dev>
References: <372643@nixpkgs.nixlore.dev> <372643.patch.200775eb1153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372643#discussion_r1929789542
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "clock-rs";
> +  version = "0.1.213";
> +
> +  src = fetchFromGitHub {
> +    owner = "Oughie";
> +    repo = "clock-rs";
> +    rev = "v${version}";

Recently a new arg `tag` was introduced, that should be used over rev, when you specifically want to fetch a tag. This avoids confusions with version branches.

```suggestion
    tag = "v${version}";
```
