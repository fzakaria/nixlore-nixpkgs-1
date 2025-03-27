From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 00:21:44 +0000
Message-ID: <393448.rc2015166733@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2014779152@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2014779152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015166733
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildGoModule {
> +  pname = "opkssh";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "openpubkey";
> +    repo = "opkssh";
> +    rev = version;

In the case where the tag is force-pushed, it is actually a good thing that you get served the "original" revision, and not the new one. It is the one for which the package was tested when merged in `nixpkgs`. This is expected.

There are for sure several thousands of `git` fetches using a commit hash. We do this when it is necessary, which happens very frequently (upstream doesn't do releases/tags, need to package a specific version...). Also, 6000 is not that huge compared to the ~40k instances of `fetchFromGitHub` alone.
However, when a tag is available, I confirm you that this is what should be done.
If you find this behavior weird/unwanted/dangerous, then I would say that it wouldn't make sense to use `nixpkgs` at all. Pinning this single package would not change anything in the grand scheme of things.
