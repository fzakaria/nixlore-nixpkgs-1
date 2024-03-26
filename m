From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 26 Mar 2024 19:42:00 +0000
Message-ID: <294347.rc1539995148@nixpkgs.nixlore.dev>
In-Reply-To: <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1539995148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -444,7 +448,14 @@ let
> [...]
> +    lib.attrsets.optionalAttrs (attrs ? src.meta.homepage) {
> +      # should point to an http-browsable source tree, if available.
> +      # fetchers like fetchFromGitHub set it automatically.
> +      # this could be handled a lot easier if we nulled it instead
> +      # of having it be undefined, but that wouldn't match the
> +      # other attributes.
> +      repository = attrs.src.meta.homepage;
> +    } // {

this doesn't work with `srcs`. need to handle `srcs` and a mix of fetchers that may or may not have homepages. here's something. can be improved probably.
```suggestion
    lib.attrsets.optionalAttrs (attrs ? src.meta.homepage || attrs ? srcs && any (src: src ? meta.homepage) attrs.srcs) {
      # should point to an http-browsable source tree, if available.
      # fetchers like fetchFromGitHub set it automatically.
      # this could be handled a lot easier if we nulled it instead
      # of having it be undefined, but that wouldn't match the
      # other attributes.
      repository = let
        getSrcs = attrs:
          if attrs ? src
          then
            [ attrs.src ]
          else
            lib.filter (src: src ? meta.homepage) attrs.srcs;
        getHomePages = srcs: map (src: src.meta.homepage) srcs;
        unlist = list:
          if lib.length list == 1
          then
            lib.elemAt list 0
          else
            list;
      in
        unlist (getHomePages (getSrcs attrs));
    } // {
```
