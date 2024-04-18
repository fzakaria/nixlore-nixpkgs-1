From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.3.0
Date: Thu, 18 Apr 2024 22:00:05 +0000
Message-ID: <305150.rc1571436735@nixpkgs.nixlore.dev>
In-Reply-To: <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev> <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150#discussion_r1571436735
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    # We can't run any actual tests without hardware, but we can at least check the binary.
> +    run-only = runCommand "${final.pname}-test" ''
> +      ${final}/bin/ykushcmd -h | grep YKUSHCMD

This grep seems mildly fragile. Is there a failure mode where the binary executes, exits with an exit code of 0 and does not work as intended?
