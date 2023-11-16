From: "KUD-00" <KUD-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Thu, 16 Nov 2023 12:42:44 +0000
Message-ID: <267461.rc1395637117@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1394942180@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1394942180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1395637117
X-GitHub-Login: KUD-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    cat > $out/bin/marcel <<EOF
> +    #!${bash}/bin/bash
> +    exec python3 -m marcel.main "\$@"
> +    EOF
> +    chmod +x $out/bin/marcel
> +    wrapProgram $out/bin/marcel \
> +    --prefix PYTHONPATH : $out/${python3.sitePackages}
> +  '';

It works! Thank you!
