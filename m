From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2cdn: init at 0.1.0 and add to pkgs.formats
Date: Wed, 20 Nov 2024 22:10:02 +0000
Message-ID: <357556.rc1851045216@nixpkgs.nixlore.dev>
In-Reply-To: <357556.rc1850301557@nixpkgs.nixlore.dev>
References: <357556@nixpkgs.nixlore.dev> <357556.rc1850301557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357556#discussion_r1851045216
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -304,6 +304,31 @@ rec {
> [...]
> +      nativeBuildInputs = [ json2cdn ];
> +      value = builtins.toJSON value;
> +      passAsFile = [ "value" ];
> +      preferLocalBuild = true;
> +    } ''
> +      json2cdn "$valuePath" > $out
> +    '') {};
> +  };

this is copied from basically everything else in the file, i thought it was fine since you know everything else is identical to this
