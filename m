From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-discord-presence: init at 0.7.0
Date: Sat, 12 Apr 2025 21:09:54 +0000
Message-ID: <398012.rc2040741282@nixpkgs.nixlore.dev>
In-Reply-To: <398012.patch.df84216c10bb@nixpkgs.nixlore.dev>
References: <398012@nixpkgs.nixlore.dev> <398012.patch.df84216c10bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398012#discussion_r2040741282
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-discord-presence/package.nix b/pkgs/by-name/ze/zed-discord-presence/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "zed-discord-presence";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "xhyrom";
> +    repo = "zed-discord-presence";
> +    tag = "v${version}";

finalAttrs makes overriding easier
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "zed-discord-presence";
  version = "0.7.0";

  src = fetchFromGitHub {
    owner = "xhyrom";
    repo = "zed-discord-presence";
    tag = "v${finalAttrs.version}";
```
