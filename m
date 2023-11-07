From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:27:08 +0000
Message-ID: <265857.rc1384702597@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.5e320dba222b@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.5e320dba222b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384702597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http3-ytproxy/package.nix b/pkgs/by-name/ht/http3-ytproxy/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = pname;
> +    rev = "4059da180bb9d7b0de10c1a041bd0e134f1b6408";
> +    hash = "sha256-ilIOkZ9lcuSigh/mMU7IGpWlFMFb2/Y11ri3659S8+I=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace main.go \
> +      --replace 'lucas-clemente/quic-go' 'quic-go/quic-go'

We should do this via a patch. Go is rather particular about it's files.
