From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: use minimal jre
Date: Wed, 17 Jul 2024 13:26:09 +0000
Message-ID: <327497.rc1681050047@nixpkgs.nixlore.dev>
In-Reply-To: <327497.rc1678844143@nixpkgs.nixlore.dev>
References: <327497@nixpkgs.nixlore.dev> <327497.rc1678844143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1681050047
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

@SuperSandro2000 I was never talking about the jre you are using in the wrapper script. I was always talking about the confusing fact that you built a custom jre with another jre. Usually you build a custom jre with a jdk. I opened a new pull request here to clean this up: https://github.com/NixOS/nixpkgs/pull/327915.

Please don't speed merge your own pull requests without resolving the conversation with the maintainer first in the future.
