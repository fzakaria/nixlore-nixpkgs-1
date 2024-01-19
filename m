From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Fri, 19 Jan 2024 01:39:55 +0000
Message-ID: <281881.rc1458179985@nixpkgs.nixlore.dev>
In-Reply-To: <281881.rc1458167051@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev> <281881.rc1458167051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1458179985
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfs_undelete/package.nix b/pkgs/by-name/xf/xfs_undelete/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    wrapProgram $out/bin/xfs_undelete \
> +      --prefix PATH : ${lib.makeBinPath [ tcl-8_6 ]}
> +    runHook postFixup
> +  '';

The wrapping used to be necessary on `release-23.11`.  I can check again.
