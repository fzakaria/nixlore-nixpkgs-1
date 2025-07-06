From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bosh-cli: reference casual openssh
Date: Sun, 06 Jul 2025 20:56:32 +0000
Message-ID: <423021.rc2188603330@nixpkgs.nixlore.dev>
In-Reply-To: <423021.patch.de2b0ffc0bcc@nixpkgs.nixlore.dev>
References: <423021@nixpkgs.nixlore.dev> <423021.patch.de2b0ffc0bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423021#discussion_r2188603330
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bosh-cli/package.nix b/pkgs/by-name/bo/bosh-cli/package.nix
> @@ -24,14 +24,15 @@ buildGoModule rec {
>    '';
>  
>    nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ (openssh.override({ withSecurityKey = false; withFIDO = false; withPAM = false; })) ];

`buildInputs` is only for libraries to link against, not for runtime executables. The original commit was better. 

Also format the file
