From: "B1kku" <B1kku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Tue, 23 Jan 2024 01:54:01 +0000
Message-ID: <279285.c1905150976@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1905150976
X-GitHub-Login: B1kku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @huantianad Thank you for your consideration and making that change. That looks good to me!
> 
> @B1kku That could work but I don't know if there is much value, since you can easily wrap the package with your own arguments:
> 
> ```nix
> myJdtls = pkgs.writeShellScriptBin "jdtls" ''
>   ${pkgs.jdt-language-server}/bin/jdtls \
>     --jvm-arg "-javaagent:${pkgs.lombok}/share/java/lombok.jar" \
>     --jvm-arg "-someotherarg" \
>     --jvm-arg "-etc"
> '';
> ```
> 
> What do you think?

Yeah that works too, I'll use that instead. Thanks!
