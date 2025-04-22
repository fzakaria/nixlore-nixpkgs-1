From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 10:41:55 +0000
Message-ID: <400760.rc2053849584@nixpkgs.nixlore.dev>
In-Reply-To: <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2053849584
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +            print("Hello, world!")
> +        EOF
> +        scspell test_file.py
> +      '';
> +    };
> +    updateScript = nix-update-script {
> +      attrPath = "pythonPackages.${pname}";
> +    };

`updateScript` is not needed for python packages, [see here](https://github.com/NixOS/nixpkgs/blob/bbe64fcc52ad33c3e6b45a95aef8fcd5c6e500e7/pkgs/development/interpreters/python/mk-python-derivation.nix#L413)
