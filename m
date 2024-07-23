From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsad: init at 22.10.0
Date: Tue, 23 Jul 2024 11:28:46 +0000
Message-ID: <319034.rc1687892154@nixpkgs.nixlore.dev>
In-Reply-To: <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
References: <319034@nixpkgs.nixlore.dev> <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319034#discussion_r1687892154
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsad/package.nix b/pkgs/by-name/gs/gsad/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  preConfigure = ''
> +    mkdir -p \
> +      $out{bin,sbin,lib,include,share} \
> +      $out/var/lib/gvm/{openvas/plugins,cert-data,users,scap-data,CA,data-objects,private/CA} \
> +      $out/var/log \
> +      $out/run/{gvmd,gsad} \
> +      $out/share/gvm/gsad
> +      #installManPage $src2/doc/gsad.8

```suggestion
```
What is supposed to be done here?

Manuals should be copied to `man` output. (It's an output target. You can copy to there.)

> outputs = [ "out" "man" ];

Look up examples in nixpkgs.
