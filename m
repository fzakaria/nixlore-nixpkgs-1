From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: init at 0.22.3
Date: Tue, 02 Apr 2024 19:10:20 +0000
Message-ID: <283305.rc1548448347@nixpkgs.nixlore.dev>
In-Reply-To: <283305.patch.86258a598932@nixpkgs.nixlore.dev>
References: <283305@nixpkgs.nixlore.dev> <283305.patch.86258a598932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283305#discussion_r1548448347
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  nativeBuildInputs = [
> +    gradle_7
> +    makeWrapper
> +  ];
> +
> +  # use the generated maven repository
> +  postPatch = ''
> +    sed -i "1ipluginManagement { repositories { maven { url '${finalAttrs.deps}' } } }" settings.gradle

I think it would be more readable to use a patch and substituteAll for this, like in https://git.hubrecht.ovh/hubrecht/nix-pkgs/src/branch/main/self/stirling-pdf/default.nix#L76
