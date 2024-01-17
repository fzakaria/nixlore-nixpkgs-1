From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unFTP: init at 0.14.5
Date: Wed, 17 Jan 2024 20:09:30 +0000
Message-ID: <281588.rc1456420153@nixpkgs.nixlore.dev>
In-Reply-To: <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev> <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588#discussion_r1456420153
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unftp/default.nix b/pkgs/servers/unftp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "unFTP";
> +  version = "0.14.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bolcom";
> +    repo = pname;

pname and repo are not considered the same and can cause issues down the path.

```suggestion
    repo = "unFTP";
```
