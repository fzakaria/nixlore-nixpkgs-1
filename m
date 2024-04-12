From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: disable gui by default and add limesuiteWithGui
Date: Fri, 12 Apr 2024 22:08:11 +0000
Message-ID: <303692.rc1563270502@nixpkgs.nixlore.dev>
In-Reply-To: <303692.patch.5ae151de0e8c@nixpkgs.nixlore.dev>
References: <303692@nixpkgs.nixlore.dev> <303692.patch.5ae151de0e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303692#discussion_r1563270502
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10490,9 +10490,17 @@ with pkgs;
> [...]
> +  inherit ({
> +    limesuite = callPackage ../applications/radio/limesuite {
> +      inherit (darwin.apple_sdk.frameworks) GLUT;
> +    };
> +    limesuiteWithGui = callPackage ../applications/radio/limesuite {
> +      withGui = true;
> +      inherit (darwin.apple_sdk.frameworks) GLUT;
> +    };

```suggestion
    limesuiteWithGui = limesuite.override {
      withGui = true;
    };
```
