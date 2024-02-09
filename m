From: "alezkv" <alezkv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sheldon: 0.7.3 -> 0.7.4
Date: Fri, 09 Feb 2024 14:17:01 +0000
Message-ID: <287249.rc1484381359@nixpkgs.nixlore.dev>
In-Reply-To: <287249.rc1483592350@nixpkgs.nixlore.dev>
References: <287249@nixpkgs.nixlore.dev> <287249.rc1483592350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287249#discussion_r1484381359
X-GitHub-Login: alezkv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -11,16 +11,16 @@
> [...]
> +  version = "0.7.4";
>  
>    src = fetchFromGitHub {
>      owner = "rossmacarthur";
>      repo = pname;
> -    rev = version;
> -    hash = "sha256-vGFR8NL3bOCUuNr0KQuAbjQMxvFbN/T9aVmf7Wxt9JU=";
> +    rev = "9a56dcfc79c6e9f9bcf8480c162c50db013bb172";

Not quite correct. Tags can be altered with '--force'
```
 ❯ git tag v1.0  
 ❯ git log                     
commit bbff49523d6bce353b8b01f87df7dcb97f709745 (HEAD -> main, tag: v1.0)
Author: Aleksey Zhukov <353748+alezkv@users.noreply.github.com>
Date:   Fri Feb 9 15:11:23 2024 +0100

    a
 ❯ echo 'b' > 'b'
 ❯ git add .
 ❯ git commit -m 'b'
 ❯ git tag v1.0 --force
 ❯ git log             
commit 953dfbb460314ae1227329e75d018dbe0f31369e (HEAD -> main, tag: v1.0)
Author: Aleksey Zhukov <353748+alezkv@users.noreply.github.com>
Date:   Fri Feb 9 15:12:20 2024 +0100

    b

commit bbff49523d6bce353b8b01f87df7dcb97f709745
Author: Aleksey Zhukov <353748+alezkv@users.noreply.github.com>
Date:   Fri Feb 9 15:11:23 2024 +0100

    a
```
