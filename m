From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:01:57 +0000
Message-ID: <402019.rc2197674567@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197674567
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +        mkdir -p /tmp/$name/source/build/resources
> +        cp ${depthai-data}/share/resources/* /tmp/$name/source/build/resources
> +        rm include/3rdparty -rf
> +      ''
> +    else
> +      ''
> +        mkdir -p /build/source/build/resources
> +        cp ${depthai-data}/share/resources/* /build/source/build/resources

This seems like it'd be fragile. Might be worth adding to `unpackPhase` instead? 

Also, consider using a symlink to avoid unnecessary copying.
