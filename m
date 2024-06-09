From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: init at 1.18.1
Date: Sun, 09 Jun 2024 23:48:36 +0000
Message-ID: <315366.rc1632431698@nixpkgs.nixlore.dev>
In-Reply-To: <315366.rc1632386163@nixpkgs.nixlore.dev>
References: <315366@nixpkgs.nixlore.dev> <315366.rc1632386163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315366#discussion_r1632431698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=main.Version=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/${meta.mainProgram}

Normally changing meta shouldn't necessarily trigger a rebuild. Also there is a tracking issue of removing overly used substitution of pname because when migrating to finalAttrs, they often break or are no longer correct, as almost any change to pname (eg adding `-headless`) would break the package or cause unintended side effects. I would say this usage of meta.mainProgram falls under the same.

Also right now an override to the package would not update this postInstall, which is probably also not really intended. 

And I myself wouldn't recommend this pattern.
