From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Wed, 03 Apr 2024 16:40:50 +0000
Message-ID: <296973.rc1550091550@nixpkgs.nixlore.dev>
In-Reply-To: <296973.patch.f92f91aa0b66@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.patch.f92f91aa0b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1550091550
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +, fetchFromGitHub
> +, installShellFiles
> +, testers
> +, little_boxes
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "little_boxes";

```suggestion
  pname = "little-boxes";
```

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming:

> Dashes in the package pname should be preserved in new variable names, rather than converted to underscores or camel cased — e.g., http-parser instead of http_parser or httpParser. The hyphenated style is preferred in all three package names.

Also for the attribute name (`by-name` directory name) and commit message I think.
