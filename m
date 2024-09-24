From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: skip some TLS tests on 20.x and 18.x
Date: Tue, 24 Sep 2024 15:31:11 +0000
Message-ID: <344086.rc1773596677@nixpkgs.nixlore.dev>
In-Reply-To: <344086.rc1773531626@nixpkgs.nixlore.dev>
References: <344086@nixpkgs.nixlore.dev> <344086.rc1773531626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344086#discussion_r1773596677
X-GitHub-Login: aduh95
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

> It’ll never be merged into 18.x or 20.x, presumably.

No reason it wouldn't. For v20.x, all (non-semver-minor) patches are typically always backported after a maturation period until it reaches maintenance (next month). For v18.x, I've opened https://github.com/nodejs/node/pull/55101 and plan to include it as well – having passing tests with OpenSSL 3.2 is useful not just for the Nix project.
It will definitely land on v22.x anyway, which is also affected.


> Do we want to just vendor this patch since we’re applying so many anyway? 

I'm not against it, but also I don't think it's necessary, it seems fine to keep the test on that list while we wait for the fix to land upstream. The minimum wait time is 48 hours for that kind of PRs in the Node.js project, so depending on whether this PR has landed, I'll either update it or I'll open a new one targeting `staging` once that happens.
