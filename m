From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 7.0.1 -> 8.0.0
Date: Wed, 29 Jan 2025 22:34:46 +0000
Message-ID: <372777.rc1934749014@nixpkgs.nixlore.dev>
In-Reply-To: <372777.patch.45e7f2e21264@nixpkgs.nixlore.dev>
References: <372777@nixpkgs.nixlore.dev> <372777.patch.45e7f2e21264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372777#discussion_r1934749014
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
> @@ -45,15 +45,11 @@ in
>  rustPlatform.buildRustPackage {
>    inherit pname version src;
>  
> -  cargoHash = "sha256-esDUzzVm5J8fKftBfk5StJzN1YzLa1p0t7BsoxzrowI=";
> +  cargoHash = "sha256-cJRv+b780daYeiAFnbhYoYNwOy9GL8x9Ve6XxG95QpU=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "";
```
We are moving to our new cargo fetcher nixpkgs-wide, please regenerate the hash.
LGTM otherwise, though I did not yet test it.
