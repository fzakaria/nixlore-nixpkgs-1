From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Expose checkValidity and add to all-packages
Date: Thu, 23 Jan 2025 12:48:49 +0000
Message-ID: <339597.rc1926925664@nixpkgs.nixlore.dev>
In-Reply-To: <339597.rc1807113655@nixpkgs.nixlore.dev>
References: <339597@nixpkgs.nixlore.dev> <339597.rc1807113655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339597#discussion_r1926925664
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -226,6 +226,8 @@ with pkgs;
>        }
>      '');
>  
> +  checkMeta = callPackage ../stdenv/generic/check-meta.nix { };

The checks are for adding a _package_ (more precisely, a function that returns a derivation) to `pkgs/top-level/all-packages.nix`; this is a function that returns an attrset.
