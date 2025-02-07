From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php84: Fails to connect to mysql
Date: Fri, 07 Feb 2025 00:41:26 +0000
Message-ID: <379852.c2641526152@nixpkgs.nixlore.dev>
In-Reply-To: <379852@nixpkgs.nixlore.dev>
References: <379852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379852#issuecomment-2641526152
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`caching_sha2_password` requires `mysqlnd` to be built with OpenSSL support. Adding `configureFlags = [ "--with-mysqlnd-ssl" ];` here should fix it: https://github.com/NixOS/nixpkgs/blob/3d41404dfd83f56844b2a16fcd3d5c4420456948/pkgs/top-level/php-packages.nix#L541-L567

I've not tested `caching_sha2_password` specifically, but I can see it's being built with OpenSSL support when that flag is passed. Before:

```
checking whether to enable extended SSL support in mysqlnd... no
```

After:

```
checking whether to enable extended SSL support in mysqlnd... yes
```
