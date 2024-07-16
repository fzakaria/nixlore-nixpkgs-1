From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: use minimal jre
Date: Tue, 16 Jul 2024 14:36:35 +0000
Message-ID: <327497.rc1679538127@nixpkgs.nixlore.dev>
In-Reply-To: <327497.rc1678844143@nixpkgs.nixlore.dev>
References: <327497@nixpkgs.nixlore.dev> <327497.rc1678844143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1679538127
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

@SuperSandro2000 I see. Does the closure size also differ whether you use `jdk = jre_headless` or if you omit it completely? It is only a buildInput at the moment so it should not matter. If it does not matter then I would just omit it.
