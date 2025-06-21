From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Sat, 21 Jun 2025 14:49:53 +0000
Message-ID: <409797.rc2160056399@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2157223441@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2157223441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2160056399
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -623,6 +628,50 @@ let
> [...]
> +            edition = "";
> +            sw_edition = "";
> +            target_sw = "";
> +            target_hw = "";
> +            language = "";
> +            other = "";
> +          } // attrs.meta.identifiers.cpeParts or { };
> +          cpe =

Why do you want to avoid ambiguity? You probably want to upload the generated CPEs to check for findings. You can not ask the vendor to change its processes, nor you support the maintainer of such problem components. Some people have a different understanding of semantic versioning and its even hard to cope with different processes.

I can share some experience with the (here unrelated) PURLs: some of the components are matched e.g. with pkg:gems/myrubygem and others with pkg:github/org/myrubygem. Conclusion: list of multiple identifiers, all of them are valid. Where / why do you see postprocessing / further structured access required? In addition once they can access the derivation, they have anyhow access to all attributes?

Please share examples or reasons, because i think we need a pragmatic approach here
