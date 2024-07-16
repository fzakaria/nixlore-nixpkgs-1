From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: use minimal jre
Date: Tue, 16 Jul 2024 07:53:43 +0000
Message-ID: <327497.rc1678930182@nixpkgs.nixlore.dev>
In-Reply-To: <327497.rc1678844143@nixpkgs.nixlore.dev>
References: <327497@nixpkgs.nixlore.dev> <327497.rc1678844143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1678930182
X-GitHub-Login: SuperSandro2000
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

I actually first tried that and it used the none headless jdk. Also since java 9 (iirc) jre and jdk are the same.
