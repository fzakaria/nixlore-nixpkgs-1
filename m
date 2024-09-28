From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: add `smime_keys` optional
Date: Sat, 28 Sep 2024 14:49:19 +0000
Message-ID: <337872.rc1779509043@nixpkgs.nixlore.dev>
In-Reply-To: <337872.patch.f9b42e36aa71@nixpkgs.nixlore.dev>
References: <337872@nixpkgs.nixlore.dev> <337872.patch.f9b42e36aa71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337872#discussion_r1779509043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -49,31 +95,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postInstall =
> +    ''
> +      wrapProgram "$out/bin/neomutt" --prefix PATH : "$out/libexec/neomutt"
> +    ''
> +    + lib.optionalString enableSmimeKeys ''
> +      install -m 755 $src/contrib/smime_keys $out/bin;
> +      substituteInPlace $out/bin/smime_keys \
> +        --replace '/usr/bin/openssl' '${openssl}/bin/openssl';

```suggestion
        --replace-fail '/usr/bin/openssl' '${openssl}/bin/openssl';
```
