From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 16.7.4 -> 16.8.1
Date: Sat, 20 Jan 2024 14:00:02 +0000
Message-ID: <280837.rc1460455362@nixpkgs.nixlore.dev>
In-Reply-To: <280837.patch.61a7604c0682@nixpkgs.nixlore.dev>
References: <280837@nixpkgs.nixlore.dev> <280837.patch.61a7604c0682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280837#discussion_r1460455362
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -19,20 +21,54 @@ let
> [...]
> +          ];
> +
> +          preInstall = ''
> +            export CARGO_HOME="$PWD/../.cargo/"
> +          '';
> +
> +          postInstall = ''
> +            cp -v $out/lib/ruby/gems/3.1.0/gems/gitlab-glfm-markdown-0.0.10/lib/glfm_markdown.so $out/lib/ruby/gems/3.1.0/gems/gitlab-glfm-markdown-0.0.10/lib/glfm_markdown

```suggestion
            mv -v $GEM_HOME/gems/${attrs.gemName}-${attrs.version}/lib/glfm_markdown{.so,}
```
something like that is probably nicer. although I hope we won't have to keep this around for so long.
