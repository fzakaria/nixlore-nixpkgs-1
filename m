From: "lucas-deangelis" <lucas-deangelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mkdocs-autolinks-plugin: 0.7.1 -> 071
Date: Fri, 05 Apr 2024 09:15:26 +0000
Message-ID: <301686.rc1553238059@nixpkgs.nixlore.dev>
In-Reply-To: <301686.patch.d9a8add36d5c@nixpkgs.nixlore.dev>
References: <301686@nixpkgs.nixlore.dev> <301686.patch.d9a8add36d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301686#discussion_r1553238059
X-GitHub-Login: lucas-deangelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
> @@ -8,15 +8,15 @@
> [...]
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "zachhannum";
>      repo = "mkdocs-autolinks-plugin";
>      # The commit messages mention version 0.7.1, but the tag is v_071.
> -    rev = "e2b649eb4db23459bcec121838f27c92c81f9ce1";
> +    rev = "refs/tags/v_${version}";

I think this is a good change, and we could use it even if we don't change the version number. The comment above would already clarify the situation, and I think pointing to a tag makes things clearer than to a commit hash.
