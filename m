From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: init at 1.5.0-unstable-2025-03-16
Date: Fri, 02 May 2025 08:01:54 +0000
Message-ID: <403214.rc2071249154@nixpkgs.nixlore.dev>
In-Reply-To: <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
References: <403214@nixpkgs.nixlore.dev> <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403214#discussion_r2071249154
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cmake --install . --prefix $out
> +  '';
> +
> +  meta = {
> +    description = "Implementation of the Diameter Protocol for Authentication, Authorization, and Accounting";
> +    homepage = "https://github.com/freeDiameter/freeDiameter";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux ++ lib.platforms.freebsd;

This should also build [on darwin](https://github.com/freeDiameter/freeDiameter/blob/master/INSTALL.OSX), no? If so, we may have this as `lib.platforms.unix`
