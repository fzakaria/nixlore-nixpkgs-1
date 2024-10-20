From: "kuglimon" <kuglimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.6
Date: Sun, 20 Oct 2024 18:55:20 +0000
Message-ID: <347284.rc1807922424@nixpkgs.nixlore.dev>
In-Reply-To: <347284.rc1807919910@nixpkgs.nixlore.dev>
References: <347284@nixpkgs.nixlore.dev> <347284.rc1807919910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347284#discussion_r1807922424
X-GitHub-Login: kuglimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    rev = "server-v${finalAttrs.version}";
> +    hash = "sha256-HCi9WLh4IEfhgkQNUVk6IGkQfYagg805Rix78zG6xt0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs_20
> +    git

From what I've understood from vtsls build setup is that it mainly uses it to apply patches to the vscode project it pulls as a submodule. It does create some other files with git shas included, but I suspect those are just for debugging.

I could patch out the whole building part and apply those patches using nix, which I did look into. The patches are included in the vtsls repo but their paths are not relative to root. I just didn't know how to apply patches with nix from the repository it's building. And there's the path issue, which is probably solvable by substitution during prePatch hook.

I'll test out `gitMinimal`, thanks!
