From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 15:21:18 +0000
Message-ID: <418507.rc2172275348@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.1de95f9df30b@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.1de95f9df30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172275348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "rossengeorgiev";
> +    repo = "gevent-eventemitter";
> +    tag = "v${version}";
> +    inherit hash;
> +  };

```suggestion
buildPythonPackage rec {
  pname = "gevent-eventemitter";
  version = "2.1";

  src = fetchFromGitHub {
    owner = "rossengeorgiev";
    repo = "gevent-eventemitter";
    tag = "v${version}";
    hash = "sha256-aW4OsQi3N5yAMdbTd8rxbb2qYMfFJBR4WQFIXvxpiMw=";
  };
```
