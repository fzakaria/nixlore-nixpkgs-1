From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unFTP: init at 0.14.5
Date: Thu, 18 Jan 2024 00:35:05 +0000
Message-ID: <281588.rc1456671969@nixpkgs.nixlore.dev>
In-Reply-To: <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev> <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588#discussion_r1456671969
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unftp/default.nix b/pkgs/servers/unftp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoSha256 = "sha256-vFu1D2GYItVGeTmd/rwmZHM/mf4zQ3tzBLux7vb+yZ0=";
> +
> +  meta = with lib; {
> +    description = "A FTP(S) server with a couple of twists written in Rust";
> +    homepage = "https://unftp.rs";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ rafaelsgirao ];
> +    platforms = platforms.unix;

I'm a bit unsure if this is reasonable, considering that we build it with `gnu` features and use `linux-pam`. I haven't looked further into it, but it sounds like this package would only run on linux, and not something like OpenBSD.
