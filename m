From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 21 Jul 2024 18:12:20 +0000
Message-ID: <326677.rc1685788645@nixpkgs.nixlore.dev>
In-Reply-To: <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev> <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1685788645
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freej2me/package.nix b/pkgs/by-name/fr/freej2me/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    jdk
> +    stripJavaArchivesHook
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace src/org/recompile/freej2me/Anbu.java \
> +      --replace-fail "/usr/local" "${placeholder "out"}"
> +  '';

SDL front-end was dropped so this can be removed, as it lives within the `SDL` class
