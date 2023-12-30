From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgitstatus: init at 2.2
Date: Sat, 30 Dec 2023 08:11:25 +0000
Message-ID: <277597.rc1438504818@nixpkgs.nixlore.dev>
In-Reply-To: <277597.rc1438490102@nixpkgs.nixlore.dev>
References: <277597@nixpkgs.nixlore.dev> <277597.rc1438490102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277597#discussion_r1438504818
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgitstatus/package.nix b/pkgs/by-name/mg/mgitstatus/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +    install -Dm 755 mgitstatus $out/bin/${finalAttrs.pname}
> +    install -D mgitstatus.1 $out/man/man1/${finalAttrs.pname}.1
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.pname; };

@mrcjkb, I read through the docs and how a lot of the existing packages do tests, I cannot find if it's recommended to explicitly fill the `command` attr or not?

I tested the test and it works fine without explicitly stating the command but I'm unsure what's the convention regarding this.
