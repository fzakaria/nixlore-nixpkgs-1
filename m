From: "ktemkin" <ktemkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.3.0
Date: Thu, 18 Apr 2024 22:08:00 +0000
Message-ID: <305150.rc1571442197@nixpkgs.nixlore.dev>
In-Reply-To: <305150.rc1571436735@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev> <305150.rc1571436735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150#discussion_r1571442197
X-GitHub-Login: ktemkin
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

For this version, this is matching against known version text -- if executable, the binary should always output this when provided with `-h`:

https://github.com/Yepkit/ykush/blob/8268c917bb054efb3fa7eaf961e104ab8df8d577/src/help/ykush_help.cpp#L30

Upstream can break this if they change their version string format; but upstream can pretty much always break test behaviors, and it seems better than no test at all. (Every option other than this one requires hardware; and there's no discrete --version command. T_T)
