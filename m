From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 15:45:10 +0000
Message-ID: <374647.rc1999065204@nixpkgs.nixlore.dev>
In-Reply-To: <374647@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999065204
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3301,6 +3301,18 @@ with pkgs;
>  
>    fastlane = callPackage ../tools/admin/fastlane { };
>  
> +  firezone-server-api = callPackage ../by-name/fi/firezone-server/package.nix {
> +    mixReleaseName = "api";
> +  };

These could be overrides in `by-name` to avoid adding to all-packages. e.g.


```nix
# pkgs/by-name/fi/firezone-server-api/package.nix
{ firezone-server }:
firezone-server.override {
  mixReleaseName = "api";
}
```

A suggestion, not a blocker.
