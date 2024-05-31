From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson2env: add tests
Date: Fri, 31 May 2024 01:23:59 +0000
Message-ID: <316029.rc1621567592@nixpkgs.nixlore.dev>
In-Reply-To: <316029.patch.0c66b01048e2@nixpkgs.nixlore.dev>
References: <316029@nixpkgs.nixlore.dev> <316029.patch.0c66b01048e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316029#discussion_r1621567592
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ejson2env/default.nix b/pkgs/tools/admin/ejson2env/default.nix
> @@ -20,6 +20,25 @@ buildGoModule rec {
>    ];
>  
>    passthru.updateScript = nix-update-script { };
> +  passthru.tests = {
> +    version = testers.testVersion { package = ejson2env; };
> +    decryption = runCommand "check-ejson2env.sh" {} ''

This is better in a separate file,  say `./tests/decryption/default.nix`:

```suggestion
    decryption = callPackage ./tests/decryption { };
```
