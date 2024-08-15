From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: add mirror
Date: Thu, 15 Aug 2024 11:32:03 +0000
Message-ID: <334834.rc1718287259@nixpkgs.nixlore.dev>
In-Reply-To: <334834.patch.3aa64fd877a9@nixpkgs.nixlore.dev>
References: <334834@nixpkgs.nixlore.dev> <334834.patch.3aa64fd877a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334834#discussion_r1718287259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
> @@ -14,10 +14,12 @@ stdenv.mkDerivation {
> [...]
> -  src = fetchFromGitHub {
> -    owner = "ungoogled-software";
> -    repo = "ungoogled-chromium";
> -    inherit rev hash;
> +  src = fetchzip {
> +    urls = [
> +      "https://github.com/ungoogled-software/ungoogled-chromium/archive/${rev}.tar.gz"
> +      "https://codeberg.org/ungoogled-software/ungoogled-chromium/archive/${rev}.tar.gz"

I don't think we can do that. There is no guarantees that the hashes are equal.
