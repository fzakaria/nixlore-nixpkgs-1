From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursier: Fix LD path for libz.so.1
Date: Tue, 17 Oct 2023 14:52:00 +0000
Message-ID: <261616.rc1362264437@nixpkgs.nixlore.dev>
In-Reply-To: <261616.rc1362208255@nixpkgs.nixlore.dev>
References: <261616@nixpkgs.nixlore.dev> <261616.rc1362208255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261616#discussion_r1362264437
X-GitHub-Login: mimame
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

Awesome @wegank! Thanks so much for your amazing advice.
After many years with NixOS and Nixpkgs and still feel so newbie
Where I can learn in deep those concepts to know these kinds of solutions?
I would like to contribute more often to Nixpkgs
Thanks so much in advance
