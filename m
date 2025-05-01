From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 14:53:33 +0000
Message-ID: <402086.rc2070367891@nixpkgs.nixlore.dev>
In-Reply-To: <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.patch.90da7eb1bc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2070367891
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    "spotlessCheck"
> +    "-DreleaseBuild=true"
> +    "-Dorg.gradle.java.home=${jdk}"
> +    "-Porg.gradle.java.installations.auto-download=false"
> +    "-Porg.gradle.java.installations.auto-detect=false"
> +  ];
> +
> +  gradleFlagsArray = [ "-DcommitId=$(cat .commit-hash)" ];

```suggestion
  preBuild = ''
    gradleFlagsArray+=(-DcommitId=$(cat .commit-hash))
  '';
```
