From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nofi: init at 0.2.4
Date: Fri, 17 Nov 2023 00:30:08 +0000
Message-ID: <267884.rc1396533192@nixpkgs.nixlore.dev>
In-Reply-To: <267884.rc1396495149@nixpkgs.nixlore.dev>
References: <267884@nixpkgs.nixlore.dev> <267884.rc1396495149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267884#discussion_r1396533192
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nofi/package.nix b/pkgs/by-name/no/nofi/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ dbus ];
> +
> +  meta = with lib; {
> +    description = "An interruption-free notification system for Linux";
> +    homepage = "https://github.com/ellsclytn/nofi/";
> +    changelog = "https://github.com/ellsclytn/nofi/raw/v${version}/CHANGELOG.md";
> +    license = [ licenses.asl20 /* or */ licenses.mit ];
> +    mainProgram = pname;

The change is meaningful under `finalAttrs` so that `pname` can be correctly overridden. Here, there is no consistent overriding, so my suggestion is purely optional.
