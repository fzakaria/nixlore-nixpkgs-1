From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Mon, 16 Dec 2024 21:24:34 +0000
Message-ID: <365690.rc1887603455@nixpkgs.nixlore.dev>
In-Reply-To: <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.patch.9a02ca1c76e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1887603455
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix b/pkgs/by-name/am/amazon-ec2-metadata-mock/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  vendorHash = "sha256-jRJX4hvfRuhR5TlZe7LsXaOlUCwmQGem2QKlX3vuk8c=";
> +
> +  subPackages = [ "cmd/" ];
> +
> +  postBuild = ''
> +    mv "$GOPATH/bin/cmd" "$GOPATH/bin/$mainProgram"
> +  '';

Do we need to enumerate each `cmd/{command}` in `subPackages` to automatically get the binary in `$out/bin`?
