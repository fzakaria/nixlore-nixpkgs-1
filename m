From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:21:04 +0000
Message-ID: <388939.rc2373122695@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373122695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    substituteInPlace bin/postal \
> +      --replace-fail "bundle" ${rubyEnv}/bin/bundle
> +
> +    substituteInPlace bin/postal \
> +      --replace-fail "script" $out/share/postal/script

```suggestion
      --replace-fail "bundle" ${rubyEnv}/bin/bundle \
      --replace-fail "script" $out/share/postal/script
```
