From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: resolve runtimme dependency
Date: Wed, 08 May 2024 09:41:03 +0000
Message-ID: <308984.rc1593745234@nixpkgs.nixlore.dev>
In-Reply-To: <308984.patch.3c5119e3b4b0@nixpkgs.nixlore.dev>
References: <308984@nixpkgs.nixlore.dev> <308984.patch.3c5119e3b4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308984#discussion_r1593745234
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
>    ++ lib.optionals rustSupport [ rustc cargo ]
>    ;
>  
> +  propagatedBuildInputs = with python.pkgs; [
> +    pyyaml

It doesn't look like this line actually ends up in the final build.
The `suricata` executable doesn't have any python path set.
