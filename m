From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 04:00:36 +0000
Message-ID: <421153.rc2174169123@nixpkgs.nixlore.dev>
In-Reply-To: <421153.patch.56457dba070b@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.patch.56457dba070b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2174169123
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  gradleBuildTask = "jvmJar";
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper
> +    installShellFiles
> +  ];

```suggestion
    stripJavaArchivesHook
  ];
```

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/java.section.md
> Also note that not using stripJavaArchivesHook will likely cause the generated .jar files to be non-deterministic, which is not optimal. Using it, however, does not always guarantee reproducibility.
