From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:54:31 +0000
Message-ID: <346043.rc1786883978@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786176766@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786176766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786883978
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix b/pkgs/by-name/ap/apple-sdk/common/remove-disallowed-packages.nix
> @@ -0,0 +1,32 @@
> [...]
> +    + ''
> +      ${lib.concatMapStringsSep "\n" (
> +        pkg:
> +        lib.concatLines (
> +          [ ''echo "Removing headers and libraries from ${pkg.package}"'' ]
> +          ++ (map (header: "rm -rf -- usr/include/${header}") pkg.headers or [ ])
> +          ++ (map (framework: "rm -rf -- System/Library/Frameworks/${framework}") pkg.frameworks or [ ])
> +          ++ (map (library: "rm -rf -- usr/lib/${library}") pkg.libraries or [ ])

The args shouldn’t be escaped because I want the globs to be interpreted by the shell.
