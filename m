From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlantis: 0.22.3 -> 0.27.0
Date: Tue, 09 Jan 2024 16:52:10 +0000
Message-ID: <279776.rc1446351827@nixpkgs.nixlore.dev>
In-Reply-To: <279776.patch.3144139e39ed@nixpkgs.nixlore.dev>
References: <279776@nixpkgs.nixlore.dev> <279776.patch.3144139e39ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279776#discussion_r1446351827
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/atlantis/default.nix b/pkgs/applications/networking/cluster/atlantis/default.nix
> @@ -2,16 +2,20 @@
> [...]
> -    sha256 = "sha256-A/FT9t5Z+Iw1mVwS3d5Cc86A9e6jVbEtmEWroVUhhtw=";
> +    hash = "sha256-a+xrmEHkSh5kicxIIxnoXgF9ep2ay5kCXwMR2sAVJIA=";
>    };
>  
> -  vendorHash = "sha256-KUkh5yx+v5g0N4yIpgpt3i+uCtOtR0Jvf2PFQcGWtm8=";
> +  patchPhase = ''
> +    substituteInPlace main.go --replace dev ${version}
> +  '';

Can you set using it with Go flags instead?
```suggestion
  ldflags = [ "-X=main.version=${version}" ];
```

(I am not 100% sure if this works in non-public vars, but we should at least try).

BTW, we probably also should set the `commit` and `date` (with Unix epoch) flags: https://github.com/runatlantis/atlantis/blob/main/main.go#L30-L32
