From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 14:12:22 +0000
Message-ID: <397658.rc2073531042@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073531042
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +        --output-file $out/$name.csv \
> +        | tee $out/$name.out
> +    done
> +  '';
> +
> +  passthru = {
> +    inherit cvode;
> +    inherit fmi-reference-fmus;

This has no value in my opinion - someone wishing to override it will better use the package arguments. Also, if you don't use `fmpy.passthru.fmi-reference-fmus` in the expression, this is basically a read only attribute.
