From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Fri, 20 Sep 2024 17:14:53 +0000
Message-ID: <341279.rc1768942224@nixpkgs.nixlore.dev>
In-Reply-To: <341279.patch.9e4efdd76b3a@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.patch.9e4efdd76b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1768942224
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klong/package.nix b/pkgs/by-name/kl/klong/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cp lib/*.kg $out/lib/klong
> +    wrapProgram $out/bin/kg --prefix KLONGPATH : $out/lib/klong
> +  '';
> +
> +  meta = {
> +    description = "Simple Array programming language";
> +    homepage = "https://t3x.org/klong";
> +    license = lib.licenses.publicDomain;

```suggestion
    license = with lib.licenses; [ publicDomain cc0 ];
```
klong allows both public domain and CC0.

> Nobody owns this code.
> It's in the public domain or whatever you call it.
> 
> If your jurisdiction does not offer the concept of the
> public domain, the Creative Commons Zero (CC0) license applies.
> See the file CC0 for a copy of the CC0 license.
