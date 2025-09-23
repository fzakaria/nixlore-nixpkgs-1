From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-kubernetes: init at 0.29.0
Date: Tue, 23 Sep 2025 08:46:03 +0000
Message-ID: <352780.rc2371605359@nixpkgs.nixlore.dev>
In-Reply-To: <352780.rc2062923337@nixpkgs.nixlore.dev>
References: <352780@nixpkgs.nixlore.dev> <352780.rc2062923337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352780#discussion_r2371605359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +buildGoModule rec {
> +  pname = "steampipe-plugin-kubernetes";
> +  version = "0.29.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "turbot";
> +    repo = "steampipe-plugin-kubernetes";
> +    rev = "refs/tags/v${version}";

It should be this instead:

```suggestion
    tag = "v${version}";
```
