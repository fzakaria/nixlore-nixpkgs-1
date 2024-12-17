From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Tue, 17 Dec 2024 18:22:27 +0000
Message-ID: <365690.rc1889018423@nixpkgs.nixlore.dev>
In-Reply-To: <365690.rc1887603455@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.rc1887603455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1889018423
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

We can merge the current PR as is. I have no idea when upstream will pull the change so I'd rather not wait on it.

We have an AWS person in the Matrix channel so we can ask them to ping people directly if needed.

I'll mess with my PR a bit more to make sure the Nix builds work.
