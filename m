From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leanify: Add simple check
Date: Thu, 30 May 2024 20:44:02 +0000
Message-ID: <315981.rc1621408690@nixpkgs.nixlore.dev>
In-Reply-To: <315981.patch.1a2fc30c4321@nixpkgs.nixlore.dev>
References: <315981@nixpkgs.nixlore.dev> <315981.patch.1a2fc30c4321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315981#discussion_r1621408690
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/leanify/default.nix b/pkgs/tools/misc/leanify/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
>  
> +  doCheck = true;
> +
> +  checkPhase = "./leanify 2> /dev/null || test $? = 1";

```suggestion
  checkPhase = ''
    runHook preCheck
    ./leanify 2> /dev/null || test $? = 1
    runHook postCheck
  '';
```

Why test `$?`?
