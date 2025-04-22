From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 11:17:22 +0000
Message-ID: <400760.rc2053901036@nixpkgs.nixlore.dev>
In-Reply-To: <400760.rc2053848557@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev> <400760.rc2053848557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760#discussion_r2053901036
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +        export HOME=$TMPDIR
> +        cat > test_file.py << 'EOF'
> +        def hello_world():
> +            print("Hello, world!")
> +        EOF
> +        scspell test_file.py
> +      '';
> +    };

Yes, just remove the lines from 32 to 53 and replace with a `versionCheckHook`. You'll find many packages in `nixpkgs` using it, feel free to come back to us if you have any issue getting it working. Don't forget to add a `meta.mainProgram`.
