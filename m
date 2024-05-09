From: "wangxiaoerYah" <wangxiaoerYah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Thu, 09 May 2024 04:53:10 +0000
Message-ID: <310156.rc1594961348@nixpkgs.nixlore.dev>
In-Reply-To: <310156.rc1594950480@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.rc1594950480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594961348
X-GitHub-Login: wangxiaoerYah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  unpackPhase = ''
> +    cp $src ${pname}.jar
> +    java -Djarmode=tools -jar ${pname}.jar extract --layers --launcher
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/application
> +    rsync -a ${pname}/dependencies/ $out/application

rsync will ignore empty folders directly, so as not to pollute the output of the package
