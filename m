From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] imageworsener: modernize and fetch source from GitHub
Date: Sun, 07 Jul 2024 07:05:43 +0000
Message-ID: <325095.rc1667623714@nixpkgs.nixlore.dev>
In-Reply-To: <325095.rc1667501131@nixpkgs.nixlore.dev>
References: <325095@nixpkgs.nixlore.dev> <325095.rc1667501131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325095#discussion_r1667623714
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      ImageWorsener is a cross-platform command-line utility and library for
> +      image scaling and other image processing. It has full support for PNG,
> +      JPEG, BMP formats, experimental support for WebP, read-only support for
> +      GIF, and limited support for some other image formats. It’s not as
> +      fast or memory-efficient as some utilities, but it’s very accurate.
> +    '';
> +    homepage = "https://entropymine.com/imageworsener/";
> +    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.rev}/changelog.txt";

Nope, because of the `.src`; a `fetchFromGitHub`’s homepage points to the GitHub repository, which is correct and reduces redundancy in the case that the repository information is changed or overridden:

```
emily@yuyuko ~/D/nixpkgs ((c1aad9eb))> nix eval .#imageworsener.meta.changelog
"https://github.com/jsummers/imageworsener/blob/1.3.5/changelog.txt"
```

Perhaps getting a little too clever, but I liked it :)
