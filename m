From: "trishtzy" <trishtzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.stem: patch deprecated test assertions
Date: Mon, 13 May 2024 13:38:26 +0000
Message-ID: <311118.rc1598495115@nixpkgs.nixlore.dev>
In-Reply-To: <311118.rc1597770854@nixpkgs.nixlore.dev>
References: <311118@nixpkgs.nixlore.dev> <311118.rc1597770854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311118#discussion_r1598495115
X-GitHub-Login: trishtzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stem/default.nix b/pkgs/development/python-modules/stem/default.nix
> @@ -23,6 +23,10 @@ buildPythonPackage rec {
>      hash = "sha256-Oc73Jx31SLzuhT9Iym5HHszKfflKZ+3aky5flXudvmI=";
>    };
>  
> +  patches = [
> +    ./assertRaisesRegexp-to-assertRaisesRegex.patch

I think patches is better as it will not fail silently. I've also made a PR to upstream https://github.com/torproject/stem/pull/155
