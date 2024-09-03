From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-skip: init at 1.0.1
Date: Tue, 03 Sep 2024 11:56:35 +0000
Message-ID: <339027.rc1741928263@nixpkgs.nixlore.dev>
In-Reply-To: <339027.patch.268db320794c@nixpkgs.nixlore.dev>
References: <339027@nixpkgs.nixlore.dev> <339027.patch.268db320794c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339027#discussion_r1741928263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/ani-skip \
> +      --replace-fail '--script-opts=%s' "--script=$out/share/mpv/scripts/skip.lua --script-opts=%s"
> +
> +    wrapProgram $out/bin/ani-skip \
> +      --suffix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}

```suggestion
      --suffix PATH : ${lib.makeBinPath [ gnugrep gnused curl fzf ]}
```
grep and sed are defaults so we don't necessarily need them
