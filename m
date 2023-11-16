From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devdash: init at 0.5.0
Date: Thu, 16 Nov 2023 19:00:58 +0000
Message-ID: <262336.rc1396201029@nixpkgs.nixlore.dev>
In-Reply-To: <262336.patch.65134c4b7fa4@nixpkgs.nixlore.dev>
References: <262336@nixpkgs.nixlore.dev> <262336.patch.65134c4b7fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262336#discussion_r1396201029
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devdash/package.nix b/pkgs/by-name/de/devdash/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-X github.com/Phantas0s/devdash/cmd.current=${version}"
> +    "-X github.com/Phantas0s/devdash/cmd.buildDate=1970-01-01-00:00:01"
> +  ];
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    find . -type f -exec sed -i -e 's|/bin/\([[:alpha:]]\{1,\}\)|/usr/bin/env \1|' {} \;

```suggestion
    shopt -s globstar
    substituteInPlace **/*.go --replace '"/bin/' '"/usr/bin/env '
    shopt -u globstar
```
