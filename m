From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Thu, 23 May 2024 10:51:19 +0000
Message-ID: <313774.rc1611461146@nixpkgs.nixlore.dev>
In-Reply-To: <313774.rc1611070980@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.rc1611070980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1611461146
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    substituteInPlace src/compiler.rs \
> +      --replace "/bin/bash" "${bash}/bin/bash"
> +  '';
> +
> +  # FIXME: currently most tests are broken, this program is still under active
> +  # development, so this is /okay/, but we should occasionally check if the
> +  # situation improves.
> +  checkFlags =

with the suggested change from https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1611077318, I can remove all the `checkFlags` and have the tests pass successfully.
![image](https://github.com/NixOS/nixpkgs/assets/71222764/08fc19c0-cdf4-4a2b-8853-2b7a8349d26d)
