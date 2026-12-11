From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 11 Dec 2026 18:35:48 +0000
Message-ID: <579760.rc4892160809@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4407190167@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4407190167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4892160809
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -207,6 +421,22 @@ let
> [...]
> +    dir="${sharedDir}/$id"
> +    mkdir -p "$dir"
> +    ${coreutils}/bin/id -un > "$dir/own-user"
> +    ${coreutils}/bin/id -gn > "$dir/own-group"
> +    echo "$$" > "$dir/pid"
> +    exec "${coreutils}/bin/sleep" infinity
> +  '';
> +

So basically leave it up to the module configuration frameworks to implement this? I don't know if this is a bad idea, but I can sense one that is for sure.
