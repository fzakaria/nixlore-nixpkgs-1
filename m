From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 28 Jun 2025 05:53:48 +0000
Message-ID: <420680.rc2173138658@nixpkgs.nixlore.dev>
In-Reply-To: <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2173138658
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +buildGoModule (finalAttrs: rec {
> +  pname = "avalanche-cli";
> +  version = "1.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ava-labs";
> +    repo = "avalanche-cli";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
