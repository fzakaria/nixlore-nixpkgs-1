From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Tue, 24 Sep 2024 14:53:09 +0000
Message-ID: <344086.rc1773531626@nixpkgs.nixlore.dev>
In-Reply-To: <344086.patch.e005e5d99f41@nixpkgs.nixlore.dev>
References: <344086@nixpkgs.nixlore.dev> <344086.patch.e005e5d99f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086#discussion_r1773531626
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -294,18 +294,13 @@ let
> [...]
>          "test-process-euid-egid"
>          "test-process-initgroups"
>          "test-process-setgroups"
>          "test-process-uid-gid"
>          "test-setproctitle"
> -        "test-tls-cli-max-version-1.3"
> -        "test-tls-client-auth"
> +        # The next test will be fixed by https://github.com/nodejs/node/pull/55089:

Do we want to just vendor this patch since we’re applying so many anyway? It’ll never be merged into 18.x or 20.x, presumably.
