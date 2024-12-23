From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfproviderdocs: init at 0.12.1
Date: Mon, 23 Dec 2024 02:33:51 +0000
Message-ID: <366576.rc1895172508@nixpkgs.nixlore.dev>
In-Reply-To: <366576.patch.513a542b4633@nixpkgs.nixlore.dev>
References: <366576@nixpkgs.nixlore.dev> <366576.patch.513a542b4633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366576#discussion_r1895172508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfproviderdocs/package.nix b/pkgs/by-name/tf/tfproviderdocs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildGoModule {
> +  pname = "tfproviderdocs";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "bflad";
> +    repo = "tfproviderdocs";
> +    rev = tag;

```suggestion
buildGoModule rec {
  pname = "tfproviderdocs";
  version = "0.12.1";

  src = fetchFromGitHub {
    owner = "bflad";
    repo = "tfproviderdocs";
    tag = "v${version}";
```
