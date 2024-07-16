From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: use minimal jre
Date: Tue, 16 Jul 2024 06:44:56 +0000
Message-ID: <327497.rc1678844143@nixpkgs.nixlore.dev>
In-Reply-To: <327497.patch.da0b044b928a@nixpkgs.nixlore.dev>
References: <327497@nixpkgs.nixlore.dev> <327497.patch.da0b044b928a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1678844143
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
> @@ -2,11 +2,22 @@
> [...]
> +let
> +  jre = jre_minimal.override {
> +    modules = [
> +      "java.base"
> +      "java.logging"
> +      "java.xml"
> +    ];
> +    jdk = jre_headless;

```suggestion
```
This looks odd. What is the intention behind setting a jdk to jre? Isn't this only a buildInput and we could just use the default jdk and thus omit this?
