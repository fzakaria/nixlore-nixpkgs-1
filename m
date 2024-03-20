From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkdocs-rss-plugin: init at 1.8.0
Date: Wed, 20 Mar 2024 14:18:46 +0000
Message-ID: <277350.rc1532164131@nixpkgs.nixlore.dev>
In-Reply-To: <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev> <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350#discussion_r1532164131
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage {
> +  pname = "mkdocs-rss-plugin";
> +  version = "1.8.0";

```suggestion
  version = "1.8.0";
  pyproject = true;

  disabled = pythonOlder "3.8";
```

see https://github.com/Guts/mkdocs-rss-plugin/blob/main/setup.py#L82
