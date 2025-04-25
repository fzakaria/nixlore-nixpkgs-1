From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: Improve toolchains test
Date: Fri, 25 Apr 2025 19:02:10 +0000
Message-ID: <395965.rc2060752901@nixpkgs.nixlore.dev>
In-Reply-To: <395965.patch.2d72e0e3ee5e@nixpkgs.nixlore.dev>
References: <395965@nixpkgs.nixlore.dev> <395965.patch.2d72e0e3ee5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395965#discussion_r2060752901
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -288,27 +287,27 @@ rec {
>              unwrapped = gradle;
>              tests = {
>                toolchains =
> +                let
> +                  javaVersion = lib.substring 0 2 (lib.getVersion jdk23);

```suggestion
                  javaVersion = lib.versions.major (lib.getVersion jdk23);
```
