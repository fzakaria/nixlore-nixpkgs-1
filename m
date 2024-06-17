From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Mon, 17 Jun 2024 16:58:01 +0000
Message-ID: <310201.rc1643123508@nixpkgs.nixlore.dev>
In-Reply-To: <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.patch.14e8a2449eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1643123508
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,84 @@
> [...]
> +      mkdir -p "$out/bin" "$out/share"
> +      cp -pR . "$out/share/${pname}/"
> +
> +      cat >> "$out/bin/${pname}" << EOF
> +      #!${runtimeShell}
> +      export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
> +      export JAVA_HOME='${jre}'
> +      if ! [ -f "\$HOME/.ZAP/config.xml" ];then

Use the builtin test syntax instead of the test command aliased to `[`
```suggestion
      if [[ ! -f "$HOME/.ZAP/config.xml" ]]; then
```
