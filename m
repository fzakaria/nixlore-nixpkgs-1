From: "cipherboy" <cipherboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.0
Date: Thu, 07 Nov 2024 00:38:52 +0000
Message-ID: <334485.rc1831898999@nixpkgs.nixlore.dev>
In-Reply-To: <334485.rc1750725753@nixpkgs.nixlore.dev>
References: <334485@nixpkgs.nixlore.dev> <334485.rc1750725753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334485#discussion_r1831898999
X-GitHub-Login: cipherboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "openbao"
> +    "bao"
> +  ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/openbao/openbao/version.GitCommit=${src.rev}"

We recently did some testing of this at GitLab and found BuildDate was completely ignored so I think you're fine leaving it off. But I think fullVersion is definitely necessary.
