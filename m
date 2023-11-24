From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alp: init at 1.1.17
Date: Fri, 24 Nov 2023 11:51:16 +0000
Message-ID: <268588.rc1404270810@nixpkgs.nixlore.dev>
In-Reply-To: <268588.patch.2b87cdd1179e@nixpkgs.nixlore.dev>
References: <268588@nixpkgs.nixlore.dev> <268588.patch.2b87cdd1179e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268588#discussion_r1404270810
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alp/package.nix b/pkgs/by-name/al/alp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # because the default testsuite runs all go tests, some of which require docker.
> +  # Docker is too expensive for https://github.com/NixOS/ofborg.
> +  checkPhase = ''
> +    go test -run Test_main_init
> +  '';
> +  buildPhase = ''
> +    go build -o $GOPATH/bin/${pname} main.go
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    
    go test -run Test_main_init
    
    runHook postCheck
  '';
  
  buildPhase = ''
    runHook preBuild
    
    go build -o $GOPATH/bin/${pname} main.go
    
    runHook postBuild
  '';
  
```
