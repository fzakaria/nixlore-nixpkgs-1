From: "Panky-codes" <Panky-codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 14:39:12 +0000
Message-ID: <321521.rc1651156882@nixpkgs.nixlore.dev>
In-Reply-To: <321521.rc1650757234@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.rc1650757234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1651156882
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp vmctl $out/bin
> +    cp -r {cmd,common,contrib,lib} $out

@h7x4 I found this gist about wrapProgram [link](https://gist.github.com/CMCDragonkai/9b65cbb1989913555c203f4fa9c23374). Should I use --set instead of --prefix?

Plus, should I make part of postFixup or is it fine if it is a part of installPhase?
