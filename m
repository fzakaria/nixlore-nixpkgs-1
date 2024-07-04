From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooklaserver: init at 2.11.1.2
Date: Thu, 04 Jul 2024 00:00:52 +0000
Message-ID: <324410.rc1664920344@nixpkgs.nixlore.dev>
In-Reply-To: <324410.rc1664906726@nixpkgs.nixlore.dev>
References: <324410@nixpkgs.nixlore.dev> <324410.rc1664906726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324410#discussion_r1664920344
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ unzip autoPatchelfHook ];
> +
> +  unpackPhase = ''
> +    tar -xvf $src
> +    unzip ${filenameMapping.${stdenv.system}}

It is more like unpack the right version, but I am open to that
