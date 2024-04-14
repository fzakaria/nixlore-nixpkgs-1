From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pace: init at 0.15.2
Date: Sun, 14 Apr 2024 11:35:58 +0000
Message-ID: <303997.rc1564644776@nixpkgs.nixlore.dev>
In-Reply-To: <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
References: <303997@nixpkgs.nixlore.dev> <303997.patch.57f408c562d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303997#discussion_r1564644776
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pace/package.nix b/pkgs/by-name/pa/pace/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  rustPlatform.buildRustPackage {
> +    pname = "pace";
> +    inherit version;
> +
> +    src = fetchFromGitHub {
> +      owner = "pace-rs";
> +      repo = "pace";
> +      rev = "pace-rs-v${version}";

```suggestion
      rev = "refs/tags/pace-rs-v${version}";
```
prevents confusion for update bots esp if an identically-named branch appears
