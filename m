From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 15:41:50 +0000
Message-ID: <376176.rc1995801807@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.067b299cf976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995801807
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/friendly-traceback/default.nix b/pkgs/development/python-modules/friendly-traceback/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    executing
> +    pure-eval
> +    stack-data
> +    six
> +  ];
> +
> +  doCheck = false;
> +

```suggestion

  pythonImportsCheck = [ "friendly_traceback" ];

```

This tries to import the module, which is an easy way to recognize packaging issues.
