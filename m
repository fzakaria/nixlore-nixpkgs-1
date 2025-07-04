From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmc-cli: init at 1.1.2
Date: Fri, 04 Jul 2025 09:31:01 +0000
Message-ID: <422351.rc2184856737@nixpkgs.nixlore.dev>
In-Reply-To: <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
References: <422351@nixpkgs.nixlore.dev> <422351.patch.903e696f0796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422351#discussion_r2184856737
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "tmc-cli";
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "rage";
> +    repo = "tmc-cli-rust";
> +    rev = "v1.1.2";

Like this:
```suggestion
    tag = "v${finalAttrs.version}";
```
(also use `tag` if you need a tag)
