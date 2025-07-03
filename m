From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Thu, 03 Jul 2025 08:19:23 +0000
Message-ID: <382756.rc2182166558@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc2179745774@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc2179745774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2182166558
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    for test in kmd-test umd-test; do
> +      substituteInPlace validation/$test/CMakeLists.txt --replace \
> +        "COMPONENT validation-npu" \
> +        "DESTINATION $validation/bin COMPONENT validation-npu"
> +    done

Applied.
