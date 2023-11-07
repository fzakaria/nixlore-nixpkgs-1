From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:26:41 +0000
Message-ID: <265857.rc1384702002@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.5e320dba222b@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.5e320dba222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384702002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http3-ytproxy/package.nix b/pkgs/by-name/ht/http3-ytproxy/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      substituteInPlace go.mod \
> +        --replace 'go 1.16' 'go 1.20'
> +      go mod tidy
> +    '';
> +    postInstall = ''
> +      cp go.mod "$out/go.mod"
> +    '';
> +  };

Why do we need to bump the go version in go.mod? Normally this shouldn't be required. Also I think it would be easier if do this in postPatch which should also avoid the preBuild phase.
