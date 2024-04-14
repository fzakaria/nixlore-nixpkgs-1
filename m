From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sarif-tools: init at 2.0.0
Date: Sun, 14 Apr 2024 22:04:42 +0000
Message-ID: <283208.rc1564949067@nixpkgs.nixlore.dev>
In-Reply-To: <283208.r1999753915@nixpkgs.nixlore.dev>
References: <283208@nixpkgs.nixlore.dev> <283208.r1999753915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283208#discussion_r1564949067
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12877,6 +12877,8 @@ with pkgs;
>  
>    sanjuuni = callPackage ../tools/graphics/sanjuuni { };
>  
> +  sarif-tools = with python3Packages; toPythonApplication sarif-tools;

write the code below into `pkgs/by-name/sa/sarif-tools/package.nix`:

```nix
{ python3Packages }:

with python3Packages; 
toPythonApplication sarif-tools
```

and delete the lines in all-packages.
