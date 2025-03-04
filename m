From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-clean-recursive: init at 1.0.0
Date: Tue, 04 Mar 2025 15:05:53 +0000
Message-ID: <386175.rc1979648351@nixpkgs.nixlore.dev>
In-Reply-To: <386175.patch.578a358e20da@nixpkgs.nixlore.dev>
References: <386175@nixpkgs.nixlore.dev> <386175.patch.578a358e20da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386175#discussion_r1979648351
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-clean-recursive/package.nix b/pkgs/by-name/ca/cargo-clean-recursive/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-clean-recursive";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "IgaguriMK";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

tag attribute directly fetches the tag, whereas rev can fetch a branch with the same name if the repo has any.
