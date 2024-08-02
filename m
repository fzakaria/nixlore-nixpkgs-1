From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avml: init at 0.14.0
Date: Fri, 02 Aug 2024 06:04:28 +0000
Message-ID: <326359.rc1701323626@nixpkgs.nixlore.dev>
In-Reply-To: <326359.patch.aa1fde65aff7@nixpkgs.nixlore.dev>
References: <326359@nixpkgs.nixlore.dev> <326359.patch.aa1fde65aff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326359#discussion_r1701323626
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avml/package.nix b/pkgs/by-name/av/avml/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "avml";
> +  version = "0.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = pname;
> +    rev = "v${version}";

It's better to be explicit.

```suggestion
    rev = "refs/tags/v${version}";
```
