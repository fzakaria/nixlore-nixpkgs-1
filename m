From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] libxml2: add patch for 5 CVEs
Date: Thu, 17 Jul 2025 07:43:34 +0000
Message-ID: <425246.rc2212558223@nixpkgs.nixlore.dev>
In-Reply-To: <425246.rc2212543150@nixpkgs.nixlore.dev>
References: <425246@nixpkgs.nixlore.dev> <425246.rc2212543150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425246#discussion_r2212558223
X-GitHub-Login: gepbird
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

Thanks, good to know that we can exclude files from the patch

(Probably I should resulve these from the other PR because commit hashes will change and the cherry-pick check will fail)
