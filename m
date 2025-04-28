From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Mon, 28 Apr 2025 12:30:11 +0000
Message-ID: <361701.rc2063557563@nixpkgs.nixlore.dev>
In-Reply-To: <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2063557563
X-GitHub-Login: FliegendeWurst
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

To make it less confusing you could set the last one to "nixpkgs" (line 47).
