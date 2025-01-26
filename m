From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 15:44:37 +0000
Message-ID: <372510.rc1929803230@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929803230
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  sourceRoot = "multiqc";
> +
> +  # Some tests run subprocess.run() with "ps" and multiqc""
> +  postPatch = ''
> +    substituteInPlace multiqc/plots/plotly/plot.py \
> +      --replace-fail '"'ps'"' '"'${lib.getExe' procps "ps"}'"'
> +    substituteInPlace tests/test_cmdline.py \
> +      --replace-fail '["'multiqc'"' '["'$out/bin/multiqc'"'

I think this can be removed and replaced with a preCheck where you update the PATH env. variable and add the directory $out/bin to it.
