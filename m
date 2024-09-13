From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Fri, 13 Sep 2024 18:45:35 +0000
Message-ID: <318913.c2349870485@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2349870485
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually do not think it is a problem  with nextcloud in particular.
If on my laptop I run:
`nix-shell -p 'pkgs.php.buildEnv { extensions = {enabled, all}: enabled ++ (with all; [ pdlib ]); }' `
and then simply
`php`
I also get the 
`Warning: PHP Startup: Unable to load dynamic library '/nix/store/da0s22pa0gq2zdvk64461hvyn3lacclq-php-pdlib-1.1.0/lib/php/extensions/pdlib.so' (tried: /nix/store/da0s22pa0gq2zdvk64461hvyn3lacclq-php-pdlib-1.1.0/lib/php/extensions/pdlib.so (/nix/store/da0s22pa0gq2zdvk64461hvyn3lacclq-php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm), /nix/store/nlb71gfszca6gc2pk3xg581r3rs36kw8-php-8.2.23/lib/php/extensions//nix/store/da0s22pa0gq2zdvk64461hvyn3lacclq-php-pdlib-1.1.0/lib/php/extensions/pdlib.so.so (/nix/store/nlb71gfszca6gc2pk3xg581r3rs36kw8-php-8.2.23/lib/php/extensions//nix/store/da0s22pa0gq2zdvk64461hvyn3lacclq-php-pdlib-1.1.0/lib/php/extensions/pdlib.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0`
