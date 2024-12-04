From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beanquery: init at 0.1.0
Date: Wed, 04 Dec 2024 08:11:06 +0000
Message-ID: <325917.rc1868921671@nixpkgs.nixlore.dev>
In-Reply-To: <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
References: <325917@nixpkgs.nixlore.dev> <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325917#discussion_r1868921671
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "beanquery";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "beancount";
> +    repo = "beanquery";
> +    rev = "v0.1.0";

```suggestion
    rev = "refs/tags/v${version}";
```
refs/tags to avoid confusion with same-name branches, ${version} so only one place needs to be updated
