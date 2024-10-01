From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink-solver: init at 1.0.0
Date: Tue, 01 Oct 2024 13:52:54 +0000
Message-ID: <345703.rc1782899604@nixpkgs.nixlore.dev>
In-Reply-To: <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
References: <345703@nixpkgs.nixlore.dev> <345703.patch.7635b05fc1f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345703#discussion_r1782899604
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oink-solver/package.nix b/pkgs/by-name/oi/oink-solver/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  postInstall = lib.optional build-extra-tools ''
> +    install -m755 {nudge,dotty,verify,simple,rngame,stgame,counter_rr,counter_dp,counter_m,counter_core,counter_rob,counter_symsi,counter_ortl,counter_qpt,tc,tc+} $out/bin/
> +  '';
> +
> +  cmakeFlags = [
> +    ''-DOINK_BUILD_EXTRA_TOOLS=${if build-extra-tools then "ON" else "OFF"}''
> +    ''-DOINK_BUILD_TESTS=${if doCheck then "ON" else "OFF"}''

`lib.cmakeBool`?
