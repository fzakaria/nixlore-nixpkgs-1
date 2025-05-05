From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 14:13:31 +0000
Message-ID: <397658.rc2073533548@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073533548
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +    # FMI type that FMPy doesn't support currently (ModelExchange)
> +    for fmu in $(find ${fmi-reference-fmus}/*.fmu ! -name "Clocks.fmu"); do
> +      name=$(basename $fmu)
> +      echo "--- START $name ---"
> +      ${fmpy}/bin/fmpy simulate $fmu \
> +        --fmi-logging \
> +        --output-file $out/$name.csv \
> +        | tee $out/$name.out

Excellent!
