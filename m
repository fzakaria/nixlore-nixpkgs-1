From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-navigator: init at 24.2.0; ansible-builder: init at 3.0.1; bindep: init at 2.11.0; onigurumacffi: init at 1.3.0
Date: Tue, 02 Apr 2024 13:30:28 +0000
Message-ID: <290631.rc1547890570@nixpkgs.nixlore.dev>
In-Reply-To: <290631.rc1508852266@nixpkgs.nixlore.dev>
References: <290631@nixpkgs.nixlore.dev> <290631.rc1508852266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290631#discussion_r1547890570
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-builder/default.nix b/pkgs/development/python-modules/ansible-builder/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    jsonschema
> +    requirements-parser
> +    pyyaml
> +  ];
> +
> +  patchPhase = ''
> +    # the upper limits of setuptools are unnecessary
> +    sed -i 's/, <=[0-9.]*//g' pyproject.toml

Sadly it doesn't work with the relax deps hook. But I added a link to the upstream ticket to resolve this issue.
