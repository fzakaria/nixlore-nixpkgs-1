From: "KUD-00" <KUD-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 15 Nov 2023 08:10:45 +0000
Message-ID: <267461.rc1393806358@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1392798188@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1392798188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1393806358
X-GitHub-Login: KUD-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cat > $out/bin/marcel-start <<EOF
> +    #!/usr/bin/env sh
> +    exec python3 -m marcel.main "\$@"
> +    EOF
> +    chmod +x $out/bin/marcel-start
> +    wrapProgram $out/bin/marcel-start \
> +    --prefix PYTHONPATH : $out/${python3.sitePackages}
> +    mv $out/bin/marcel-start $out/bin/marcel

my mistake. can write over the generated file.
