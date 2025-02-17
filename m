From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Mon, 17 Feb 2025 17:37:12 +0000
Message-ID: <382630.rc1958605008@nixpkgs.nixlore.dev>
In-Reply-To: <382630.rc1958314648@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.rc1958314648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1958605008
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
> @@ -39,7 +41,7 @@ buildGoModule rec {
>      mainProgram = "age-plugin-tpm";
>      homepage = "https://github.com/Foxboron/age-plugin-tpm";
>      license = licenses.mit;
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

`age` is not dependent on hardware support though. `go-tpm` (which `age-plugin-tpm` uses) support Linux and Windows, so encrypt+decrypt *probably* works? Apple platforms does not support TPMs at all.

Note I don't run Windows nor test things I write on there.
