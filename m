From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: fix tests with an upstream patch for numpy_2
Date: Wed, 18 Dec 2024 11:19:28 +0000
Message-ID: <365839.rc1890068678@nixpkgs.nixlore.dev>
In-Reply-To: <365839.patch.11115486857e@nixpkgs.nixlore.dev>
References: <365839@nixpkgs.nixlore.dev> <365839.patch.11115486857e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365839#discussion_r1890068678
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -292,6 +293,12 @@ stdenv.mkDerivation (finalAttrs: (shared // {
>    patches = [
>      # Not accepted upstream, see https://github.com/gnuradio/gnuradio/pull/5227
>      ./modtool-newmod-permissions.patch
> +    # https://github.com/gnuradio/gnuradio/issues/7458
> +    (fetchpatch {
> +      name = "gnuradio-numpy_2-compatibility.patch";
> +      url = "https://github.com/gnuradio/gnuradio/commit/4be7ac7b5095a4c0d394456934102b8666b7c68c.patch";

```suggestion
      url = "https://github.com/gnuradio/gnuradio/commit/8fbc5eb4b7214a4cb029ccae97205a85d49bdd48.patch";
```
This is the merged commit, in case the PR branch is ever deleted.
The hash should be the same but I didn't check.

LGTM otherwise
