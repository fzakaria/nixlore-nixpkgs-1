From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Thu, 23 Nov 2023 20:40:51 +0000
Message-ID: <268588.rc1403712693@nixpkgs.nixlore.dev>
In-Reply-To: <268588.rc1403422318@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.rc1403422318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1403712693
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +  vendorHash = "sha256-a2CQZKN/rPWh/Pn9gXfSArTCcGST472tsz1Kqm7M4vM=";
> +  sourceRoot = "${src.name}/linux";
> +  checkPhase = ''
> +    go test -run Test_main_init
> +  '';
> +  buildPhase = ''
> +    go build -o $GOPATH/bin/${pname} main.go

Hum, indeed Docker is too huge.

Nonetheless, you should explain why you did this - not only to me, but in the form of a comment.

Something like 

```nix
#  Executing Go commands directly, because the default testsuite requires Docker
```
