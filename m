From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msecli: init at 10.01.012024.00
Date: Fri, 23 Aug 2024 18:26:48 +0000
Message-ID: <328352.rc1729366853@nixpkgs.nixlore.dev>
In-Reply-To: <328352.rc1729066852@nixpkgs.nixlore.dev>
References: <328352@nixpkgs.nixlore.dev> <328352.rc1729066852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328352#discussion_r1729366853
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  unpackEnv = buildFHSEnv { name = "${pname}-unpackEnv"; };
> +
> +  unpackPhase = ''
> +    cp "$src" ${src.name}
> +    chmod +x ${src.name}
> +    # ignore the exit code as the installer
> +    # fails at optional steps due to read only FHS
> +    ${unpackEnv}/bin/${unpackEnv.name} -c "./${src.name} --mode unattended --prefix bin || true"

Not a hassle at all. Thank you for taking the time to review the PR.
Refactored and squashed.
