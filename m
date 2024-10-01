From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init at 0.8.7
Date: Tue, 01 Oct 2024 18:54:49 +0000
Message-ID: <345714.rc1783344871@nixpkgs.nixlore.dev>
In-Reply-To: <345714.patch.7552231e3555@nixpkgs.nixlore.dev>
References: <345714@nixpkgs.nixlore.dev> <345714.patch.7552231e3555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345714#discussion_r1783344871
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +      runHook preInstall
> +      mkdir -p $out/${pname} $out/bin
> +      cp -r ./* $out/${pname}/
> +      runHook postInstall
> +    '';
> +
> +    preFixup = ''
> +      makeWrapper $out/${pname}/${pname} $out/bin/${pname} \

Don't use pname, here and above, it'll break the whole derivation, if someone just overrides pname.
