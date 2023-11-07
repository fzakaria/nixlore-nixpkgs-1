From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 16:01:52 +0000
Message-ID: <265857.rc1385167582@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1384702597@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1384702597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1385167582
X-GitHub-Login: 999eagle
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

I've changed this dependency update, the go bump and running `go mod tidy` to be applied through a patch.
