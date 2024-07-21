From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zap: changed to unix platform
Date: Sun, 21 Jul 2024 20:05:31 +0000
Message-ID: <310201.rc1685804048@nixpkgs.nixlore.dev>
In-Reply-To: <310201.rc1643121413@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev> <310201.rc1643121413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201#discussion_r1685804048
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
> @@ -1,46 +1,84 @@
> [...]
> +      #!${runtimeShell}
> +      export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
> +      export JAVA_HOME='${jre}'
> +      if ! [ -f "\$HOME/.ZAP/config.xml" ];then
> +        mkdir -p "\$HOME/.ZAP"
> +        head -n 2 $out/share/${pname}/xml/config.xml > "\$HOME/.ZAP/config.xml"
> +        echo "<version>${version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
> +        tail -n +3 $out/share/${pname}/xml/config.xml >> "\$HOME/.ZAP/config.xml"

the intent of this PR is to bring support to macos, without much change on linux code, I have no idea why that is there or what it does
