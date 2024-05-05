From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gate: init at 0.36.7
Date: Sun, 05 May 2024 12:50:34 +0000
Message-ID: <309073.rc1590307777@nixpkgs.nixlore.dev>
In-Reply-To: <309073.patch.615655491933@nixpkgs.nixlore.dev>
References: <309073@nixpkgs.nixlore.dev> <309073.patch.615655491933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309073#discussion_r1590307777
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "gate";
> +  version = "0.36.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "minekube";
> +    repo = "gate";
> +    rev = "v${version}";

If this is is a tag, avoid tag/branch confusion:

```diff
- rev = "v${version}";
+ rev = "refs/tags/v${version}";
```
