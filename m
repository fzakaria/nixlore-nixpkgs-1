From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursier: Fix LD path for libz.so.1
Date: Tue, 17 Oct 2023 14:20:00 +0000
Message-ID: <261616.rc1362208255@nixpkgs.nixlore.dev>
In-Reply-To: <261616.patch.2bffcc4f2843@nixpkgs.nixlore.dev>
References: <261616@nixpkgs.nixlore.dev> <261616.patch.2bffcc4f2843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261616#discussion_r1362208255
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
> @@ -33,6 +38,10 @@ stdenv.mkDerivation rec {
>      fi
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/cs --prefix "LD_LIBRARY_PATH" : "${libPath}"

Would you please test if adding `autoPatchelfHook` to `nativeBuildInputs` and adding `zlib` to `buildInputs` work?
