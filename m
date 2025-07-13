From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{r,s,t}*: migrate to pyproject = true
Date: Sun, 13 Jul 2025 13:56:08 +0000
Message-ID: <424631.rc2203399891@nixpkgs.nixlore.dev>
In-Reply-To: <424631.rc2202865805@nixpkgs.nixlore.dev>
References: <424631@nixpkgs.nixlore.dev> <424631.rc2202865805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424631#discussion_r2203399891
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuir/package.nix b/pkgs/by-name/tu/tuir/package.nix
> @@ -17,31 +17,28 @@ buildPythonApplication rec {
>      hash = "sha256-VYBtD3Ex6+iIRNvX6jF0b0iPvno41/58xCRydiyssvk=";
>    };
>  
> -  # Tests try to access network
> -  doCheck = false;

Disabled a few tests (on darwin only) and added `__darwinAllowLocalNetworking = true` for the network permission errors.
