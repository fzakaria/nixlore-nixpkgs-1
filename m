From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 19:59:51 +0000
Message-ID: <367042.rc1894679989@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894641928@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894641928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894679989
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +in
> +
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "Dark-Alex-17";
> +    repo = "managarr";
> +    rev = "v${version}";

Use gitUpdater instead of nix-update-script, then you only need to specify rev-prefix

Ex: `passthru.updateScript = gitUpdater { rev-prefix = "v"; };`
