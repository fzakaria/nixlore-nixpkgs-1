From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 10 Dec 2024 19:35:41 +0000
Message-ID: <341598.rc1878717345@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.a50c9800bc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1878717345
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crab-hole/package.nix b/pkgs/by-name/cr/crab-hole/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "crab-hole";
> +  version = "0.1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "LuckyTurtleDev";
> +    repo = "crab-hole";
> +    rev = "eae420c94679d17db7f6bf498eec258a792cdd18";

With this you should be able to use `nix run nixpkgs#nix-update -- --commit crab-hole` to automatically update and commit the nix expression when the new version of `crab-hole` is tagged.
```suggestion
    rev = "refs/tags/v${version}";
```
But you'll need a `rec` after `rustPlatform.buildRustPackage`
