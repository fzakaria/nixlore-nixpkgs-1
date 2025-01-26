From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 18:23:23 +0000
Message-ID: <372510.rc1929837846@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929837846
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  ];
> +
> +  # Some tests run subprocess.run() with "multiqc"
> +  preCheck = ''
> +    chmod -R u+w ../test-data
> +    ln -s ../test-data .
> +    export PATH=$PATH:$out/bin
> +  '';

This step is related to the tests/checks, therefore it should be after the declaration of the dependencies (`dependencies`, `optional-dependencies`).

The idea here is to group attributes logically so that when you read the derivation, it's easy to understand and in the right order.
