From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] libxml2: add patch for 5 CVEs
Date: Thu, 17 Jul 2025 07:38:13 +0000
Message-ID: <425246.rc2212543150@nixpkgs.nixlore.dev>
In-Reply-To: <425246.patch.47bb459c41f7@nixpkgs.nixlore.dev>
References: <425246@nixpkgs.nixlore.dev> <425246.patch.47bb459c41f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425246#discussion_r2212543150
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -51,6 +52,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch2 {
> +      name = "CVE-2025-49794-49796.patch";
> +      url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/f7ebc65f05bffded58d1e1b2138eb124c2e44f21.patch";
> +      hash = "sha256-k+IGq6pbv9EA7o+uDocEAUqIammEjLj27Z+2RF5EMrs=";
> +    })
> +    # same as upstream but skipped the tests, they were rewritten from schematron to C
> +    # https://gitlab.gnome.org/GNOME/libxml2/-/commit/c24909ba2601848825b49a60f988222da3019667.patch
> +    ./CVE-2025-49795.patch

```suggestion
    (fetchpatch2 {
      name = "CVE-2025-49795.patch";
      url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/c24909ba2601848825b49a60f988222da3019667.patch";
      hash = "sha256-r7PYKr5cDDNNMtM3ogNLsucPFTwP/uoC7McijyLl4kU=";
      excludes = [ "runtest.c" ]; # tests were rewritten in C and are on schematron for 2.13.x, meaning this does not apply
    })
```
I suggest fetching this patch too, makes review simpler because there is less to compare. And delete the vendored patch file then.
