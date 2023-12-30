From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Sat, 30 Dec 2023 05:58:59 +0000
Message-ID: <277597.rc1438476837@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1438396687@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1438396687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1438476837
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/man/man1
> +    install -m 755 mgitstatus $out/bin/${pname}
> +    install mgitstatus.1 $out/man/man1

> Consider using `installManPage mgitstatus.1`.

I cannot find a command like that? Can you reference it? Even so, I'd rather not add an extra dependency for no real benefit.
