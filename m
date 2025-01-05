From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: 1.4.3 -> 1.5.0, tweak, fetchFromGitHub, versionCheckHook
Date: Sun, 05 Jan 2025 13:23:50 +0000
Message-ID: <370904.rc1903270626@nixpkgs.nixlore.dev>
In-Reply-To: <370904.rc1903159728@nixpkgs.nixlore.dev>
References: <370904@nixpkgs.nixlore.dev> <370904.rc1903159728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370904#discussion_r1903270626
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
> @@ -2,48 +2,67 @@
> [...]
>      "PyYAML"
> +    "requests-cache"
>    ];
>  
> -  meta = with lib; {
> -    broken = stdenv.hostPlatform.isDarwin;
> +  doInstallCheck = true;
> +  nativeCheckInputs = [ versionCheckHook ];

I tested it and it failed because there is no tests. I did rollback this change.
