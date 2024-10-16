From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 07:54:40 +0000
Message-ID: <348717.rc1802549167@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802549167
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "alist-org";
> +    repo = "alist";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-1nqveTEYrN9kYAOMTbLPw0MFNNNbFOqej+d+aTLAZ1o=";
> +  };
> +  web = fetchurl {

Ideally, we should build `web` from source.

It is fine to use the upstream built `web` for now.  Please add `sourceProvenance = with sourceTypes; [ fromSource binaryBytecode ]`.  `binaryBytecode` may not be accurate but it is the best matched one for now, see https://github.com/NixOS/nixpkgs/issues/335487.
