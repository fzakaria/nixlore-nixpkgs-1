From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobang: unbreak, modernize
Date: Thu, 23 May 2024 15:39:04 +0000
Message-ID: <313729.rc1611925615@nixpkgs.nixlore.dev>
In-Reply-To: <313729.patch.a1090bebdcca@nixpkgs.nixlore.dev>
References: <313729@nixpkgs.nixlore.dev> <313729.patch.a1090bebdcca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313729#discussion_r1611925615
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gobang/package.nix b/pkgs/by-name/go/gobang/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "gobang";
> +  version = "0.1.0-alpha.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "tako8ki";
> +    repo = pname;

`repo = pname` is an anti pattern, see here https://github.com/NixOS/nixpkgs/issues/277994
