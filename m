From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 15:20:10 +0000
Message-ID: <277394.rc1438300264@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437949901@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437949901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1438300264
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [ commandlines ];
> +
> +  nativeCheckInputs = [ unittestCheckHook pexpect naked ];
> +
> +  preCheck = "cd tests";
> +
> +  passthru.updateScript = nix-update-script {};
> +

Yes, but in my tests it only works if src is built with `fetchPypi`. `fetchFromGitHub` doesn't work.
