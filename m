From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 12:50:18 +0000
Message-ID: <397658.rc2066265780@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066265780
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +      };
> +    in
> +    # Just check that the execution passes; don't verify any numerical
> +    # results.
> +    runCommand "${pname}-test" { } ''
> +      ${fmpy}/bin/fmpy --help
> +      for $fmu in ${ref-fmus}/*.fmu; do ${fmpy}/bin/fmpy simulate $fmu; done
> +      mkdir $out

I'm not very familiar with the software, but maybe putting simulation results in `$out` could be interesting and useful in the future?
