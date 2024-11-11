From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] textidote: init at 0.8.3
Date: Mon, 11 Nov 2024 12:55:56 +0000
Message-ID: <321054.rc1836631795@nixpkgs.nixlore.dev>
In-Reply-To: <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
References: <321054@nixpkgs.nixlore.dev> <321054.patch.c358956633a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321054#discussion_r1836631795
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textidote/package.nix b/pkgs/by-name/te/textidote/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  src = populated-src;
> +
> +  nativeBuildInputs = [
> +    ant
> +    jdk
> +    makeWrapper
> +    stripJavaArchivesHook
> +  ];

```suggestion
  nativeBuildInputs = [
    ant
    makeWrapper
    stripJavaArchivesHook
  ];

  buildInputs = [
    jdk
  ];
```
Otherwise it doesn't build with strictDeps = true.
