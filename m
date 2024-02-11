From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripthaus: init at 0.5.1
Date: Sun, 11 Feb 2024 18:17:03 +0000
Message-ID: <286194.rc1485640083@nixpkgs.nixlore.dev>
In-Reply-To: <286194.rc1485638961@nixpkgs.nixlore.dev>
References: <286194@nixpkgs.nixlore.dev> <286194.rc1485638961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286194#discussion_r1485640083
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scripthaus/package.nix b/pkgs/by-name/sc/scripthaus/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-GUZNPLBgqN1zBzCcPl7TB9/4/Yk4e7K6I20nVaM6ank=";
> +
> +  CGO_ENABLED = 1;
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/${pname}

i'm not golang expert (even golang programmer, i'm c# 🙂). On their [github](https://github.com/scripthaus-dev/scripthaus) they say it should be build using `CGO_ENABLED=1 go build -o scripthaus cmd/main.go`. I've tried other ways but without success, so i thought "why not KISS?". 

Do you have any idea to improve this?
