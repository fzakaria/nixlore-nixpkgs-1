From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.writers: improve and document {makeScriptWriter,makeScriptWriterBin}
Date: Sat, 10 Aug 2024 16:46:58 +0000
Message-ID: <333270.rc1712673147@nixpkgs.nixlore.dev>
In-Reply-To: <333270.rc1712665675@nixpkgs.nixlore.dev>
References: <333270@nixpkgs.nixlore.dev> <333270.rc1712665675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333270#discussion_r1712673147
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -605,8 +774,7 @@ rec {
>    writePython3 = makePythonWriter pkgs.python3 pkgs.python3Packages buildPackages.python3Packages;
>  
>    # writePython3Bin takes the same arguments as writePython3 but outputs a directory (like writeScriptBin)
> -  writePython3Bin = name:
> -    writePython3 "/bin/${name}";
> +  writePython3Bin = name: writePython3 "/bin/${name}";

Yes sorry for the confusion. I had a failing CI Check that told me to Format with nixfmt in another PR and assumed that this is required for all Files now. Seems i need to follow the rfc more closely or wait for the CI to fail.
