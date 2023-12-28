From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 13:41:39 +0000
Message-ID: <276997.rc1437675537@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1437675537
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share"
> +    cp -aR . "$out/share/${pname}/"
> +    cat > "$out/bin/${pname}" << EOF

What if you use `makeWrapper` here? I believe you can use something like this:

```
makeWrapper $out/share/${pname}/bin/${pname} $out/bin/${pname} \
  --set JAVA_HOME=${jre}
  --prefix PATH : ${lib.makeBinPath [ jre ]}
```
