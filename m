From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bleep: 0.0.7 -> 0.0.9
Date: Mon, 28 Oct 2024 13:50:40 +0000
Message-ID: <346909.rc1819095387@nixpkgs.nixlore.dev>
In-Reply-To: <346909.patch.7aa21ca5d32f@nixpkgs.nixlore.dev>
References: <346909@nixpkgs.nixlore.dev> <346909.patch.7aa21ca5d32f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346909#discussion_r1819095387
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -59,6 +60,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>          --zsh <(bleep install-tab-completions-zsh --stdout) \
>      '';
> 
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "bleep --help | grep \"Bleeping\" | awk '{print $5}' | tr -d ')'";

```suggestion
    command = "bleep --help | sed -n '/Bleeping/s/[^0-9.]//gp'"
```

I guess a single sed call with "show only lines with `Bleeping` and remove all other characters than `0-9.`" is more simple
