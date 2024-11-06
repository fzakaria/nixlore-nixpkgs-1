From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.0
Date: Wed, 06 Nov 2024 23:28:46 +0000
Message-ID: <334485.rc1831851428@nixpkgs.nixlore.dev>
In-Reply-To: <334485.rc1750725753@nixpkgs.nixlore.dev>
References: <334485@nixpkgs.nixlore.dev> <334485.rc1750725753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334485#discussion_r1831851428
X-GitHub-Login: brianmay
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

Is this the only blocker?

I think `fullVersion` should just be set to `${version}`, correct?

Doing a search for in this repo for `BuildDate`, it is often set to a dummy string, such as `unknown`, `1970-01-01T00:00:00Z`, or a hard-coded date (that presumably gets updated with a new release).
