From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Thu, 19 Oct 2023 16:35:39 +0000
Message-ID: <261378.rc1365833230@nixpkgs.nixlore.dev>
In-Reply-To: <261378.r1688197143@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.r1688197143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1365833230
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp/default.nix b/pkgs/tools/system/auto-epp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 auto-epp $out/bin/auto-epp
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = pname;

nit: while i understand the intent here, it's semantically wrong. The executable doesn't necessarily have the same name as the package - it just happens to be the case here (and for many other packages as well).
