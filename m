From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcm2niix: wrap with pigz binary for parallel output compression
Date: Fri, 17 Jan 2025 01:03:36 +0000
Message-ID: <325863.rc1919422114@nixpkgs.nixlore.dev>
In-Reply-To: <325863.patch.7c3ad5509095@nixpkgs.nixlore.dev>
References: <325863@nixpkgs.nixlore.dev> <325863.patch.7c3ad5509095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325863#discussion_r1919422114
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcm2niix/package.nix b/pkgs/by-name/dc/dcm2niix/package.nix
> @@ -63,6 +70,10 @@ stdenv.mkDerivation (finalAttrs: {
>        "-DZLIB_IMPLEMENTATION=Cloudflare"
>      ];
>  
> +  postInstall = lib.optionalString withPigz ''
> +    wrapProgram $out/bin/dcm2niix --set PATH "${lib.makeBinPath [ pigz ]}"

Would it make sense to rather prefix the PATH?
