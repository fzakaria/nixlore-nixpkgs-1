From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Tue, 29 Apr 2025 10:09:15 +0000
Message-ID: <361701.rc2065987091@nixpkgs.nixlore.dev>
In-Reply-To: <361701.rc2063557563@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.rc2063557563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2065987091
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = audiveris;
> +    command = "audiveris -help";
> +    # The suffix after the colon originates from -PprogramBuild
> +    version = "${finalAttrs.version}:${finalAttrs.version}";

Agree.
