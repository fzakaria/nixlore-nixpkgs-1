From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 0.3.8
Date: Wed, 03 Apr 2024 06:34:30 +0000
Message-ID: <301155.rc1548991539@nixpkgs.nixlore.dev>
In-Reply-To: <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
References: <301155@nixpkgs.nixlore.dev> <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301155#discussion_r1548991539
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      pnpm install --frozen-lockfile --ignore-script
> +
> +      rm -rf $out/v3/tmp
> +      for f in $(find $out -name "*.json"); do
> +        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
> +        jq --sort-keys . $f | sponge $f
> +      done
> +    '';

```suggestion
      runHook postInstall
    '';
```
