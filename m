From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Tue, 04 Jun 2024 23:28:47 +0000
Message-ID: <314450.rc1626742380@nixpkgs.nixlore.dev>
In-Reply-To: <314450.rc1617132332@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.rc1617132332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1626742380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    install -Dm755 koboldcpp.py "$out/bin/koboldcpp.unwrapped"
> +    cp *.so "$out/bin"
> +    cp *.embd "$out/bin"
> +
> +    ${lib.optionalString (!koboldLiteSupport) ''
> +      rm "$out/bin/kcpp_docs.embd"
> +      rm "$out/bin/klite.embd"
> +    ''}

Not really, Doing it like my suggestion uses less code and string interpolation has usually some edge cases and is generally more complex in multiline strings.
