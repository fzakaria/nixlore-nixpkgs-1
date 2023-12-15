From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot-plugins.gitea: init at 1.7.2
Date: Fri, 15 Dec 2023 00:14:02 +0000
Message-ID: <261453.rc1427425710@nixpkgs.nixlore.dev>
In-Reply-To: <261453.patch.e07dfc3ad1ed@nixpkgs.nixlore.dev>
References: <261453@nixpkgs.nixlore.dev> <261453.patch.e07dfc3ad1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261453#discussion_r1427425710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
> @@ -176,4 +176,26 @@
> [...]
> +    src = fetchPypi {
> +      inherit pname version;
> +      hash = "sha256-zfHq7xmvKKVl+OuEXvsQg2T23gJGbGl3rKeTkc/oFG0=";
> +    };
> +
> +    buildInputs = [ buildbot-pkg ];
> +    propgagatedBuildInputs = [ requests ];
> +    checkInputs = [ buildbot requests ];

Shouldn't this be nativeCheckInputs? Also it shouldn't be required to duplicate entries with propgagatedBuildInputs
