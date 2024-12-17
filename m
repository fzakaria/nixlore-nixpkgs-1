From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-metadata-mock: init at 1.13.0
Date: Tue, 17 Dec 2024 17:44:20 +0000
Message-ID: <365690.rc1888958284@nixpkgs.nixlore.dev>
In-Reply-To: <365690.rc1887603455@nixpkgs.nixlore.dev>
References: <365690@nixpkgs.nixlore.dev> <365690.rc1887603455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365690#discussion_r1888958284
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

Looks like it's only the legacy [`testVersion`](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion) check that looks at `meta.mainProgram` then `pname` then `name`.

[`versionCheckHook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) defaults to `${placeholder "out"}/bin/${pname}`. Added `versionCheckProgram = "${builtins.placeholder "out"}/bin/ec2-metadata-mock";` to the above.
