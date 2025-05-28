From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: patch a linker issue on x86_64-darwin
Date: Wed, 28 May 2025 11:25:35 +0000
Message-ID: <411708.rc2111609296@nixpkgs.nixlore.dev>
In-Reply-To: <411708.rc2111593904@nixpkgs.nixlore.dev>
References: <411708@nixpkgs.nixlore.dev> <411708.rc2111593904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411708#discussion_r2111609296
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/process-compose/package.nix b/pkgs/by-name/pr/process-compose/package.nix
> @@ -29,6 +30,15 @@ buildGoModule rec {
> [...]
> +  patches = [
> +    # Fix a linker issue with dlopen on x86_64-darwin
> +    # https://github.com/f1bonacc1/process-compose/pull/342
> +    (fetchpatch2 {
> +      url = "https://github.com/f1bonacc1/process-compose/pull/342.patch";
> +      hash = "sha256-uaXgLeY+ZxopDRW0ZEX9aBx3AHUZesk2jkLDeS0nxqk=";
> +    })
> +  ];

Great, fair reason to not do it like that then, IMO. 
Let's give the maintainer a day to accept the change + release, otherwise we can proceed as-is.
