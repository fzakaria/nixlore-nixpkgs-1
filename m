From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `tflint-plugins.tflint-ruleset-google`: init
Date: Tue, 05 Dec 2023 19:47:03 +0000
Message-ID: <261430.rc1416200100@nixpkgs.nixlore.dev>
In-Reply-To: <261430.patch.41e9f51a78e9@nixpkgs.nixlore.dev>
References: <261430@nixpkgs.nixlore.dev> <261430.patch.41e9f51a78e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261430#discussion_r1416200100
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix b/pkgs/development/tools/analysis/tflint-plugins/tflint-ruleset-google.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rm integration/integration_test.go
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/github.com/terraform-linters/${pname}/${version}
> +    mv $out/bin/${pname} $out/github.com/terraform-linters/${pname}/${version}/
> +    # remove other binaries from bin
> +    rm -R $out/bin

Can you set `subPackages` instead, to avoid building the other binaries?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#subpackages-var-go-subpackages
