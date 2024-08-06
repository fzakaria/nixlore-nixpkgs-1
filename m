From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 06:17:35 +0000
Message-ID: <332501.rc1704967616@nixpkgs.nixlore.dev>
In-Reply-To: <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.patch.188484bb9633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1704967616
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/package.nix b/pkgs/by-name/sy/sysdig-cli-scanner/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    wrapProgram $out/bin/sysdig-cli-scanner \
> +      --add-flags --dbpath="/tmp/sysdig-cli-scanner/"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A versatile tool for scanning container images and directories using Sysdig";

According to the [recommendations for meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) description should
* not start with an article
* avoid subjective language
```suggestion
    description = "Tool for scanning container images and directories using Sysdig";
```
