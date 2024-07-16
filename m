From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdxgen: 10.5.2 -> 10.8.1
Date: Tue, 16 Jul 2024 05:31:34 +0000
Message-ID: <326449.rc1678779557@nixpkgs.nixlore.dev>
In-Reply-To: <326449.patch.af9f09f87e47@nixpkgs.nixlore.dev>
References: <326449@nixpkgs.nixlore.dev> <326449.patch.af9f09f87e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326449#discussion_r1678779557
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cdxgen/default.nix b/pkgs/tools/security/cdxgen/default.nix
> @@ -1,26 +1,66 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/lib
> +    cp -r * $out/lib
> +    makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen" --add-flags "$out/lib/bin/cdxgen.js"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/evinse" --add-flags "$out/lib/bin/evinse.js"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/repl" --add-flags "$out/lib/bin/repl.js"
> +    makeWrapper ${nodejs}/bin/node "$out/bin/verify" --add-flags "$out/lib/bin/verify.js"

I am not sure what the other binaries do. But I would name them like `cdxgen-evinse` etc.
