From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensort: init at 1.5
Date: Wed, 14 Aug 2024 18:03:29 +0000
Message-ID: <333774.rc1717355810@nixpkgs.nixlore.dev>
In-Reply-To: <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
References: <333774@nixpkgs.nixlore.dev> <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333774#discussion_r1717355810
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    cd ${name}-${version}
> +    make CFLAGS="-O3 -Wall -Wno-unused-result -Wno-maybe-uninitialized -Wno-format-security"
> +    install -Dm755 gensort $out/bin/gensort
> +    install -Dm755 valsort $out/bin/valsort
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid `with lib;`
