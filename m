From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-sessionizer: 0.3.2 -> 0.4.0-unstable-2024-02-06
Date: Sat, 10 Feb 2024 16:40:54 +0000
Message-ID: <287038.rc1485194441@nixpkgs.nixlore.dev>
In-Reply-To: <287038.rc1485188123@nixpkgs.nixlore.dev>
References: <287038@nixpkgs.nixlore.dev> <287038.rc1485188123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287038#discussion_r1485194441
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -19,16 +20,19 @@ in rustPlatform.buildRustPackage {
> [...]
> +    rev = "79ab43a4087aa7e4e865cab6a181dfd24c6e7a90";
> +    hash = "sha256-gzbCeNZML2ygIy/H3uT9apahqI+4hmrTwgXvcZq4Xog=";
>    };
>  
> -  cargoHash = "sha256-ZOWoUBna8U0A/sYwXMf4Z7Vi+KqM7VinWhmtO8Q0HtU=";
> +  cargoHash = "sha256-7pjJG55O2MSCFBOlJk3tKk3l+RC08L9kv8GFEwsyNzU=";
>  
>    passthru.tests.version = testers.testVersion {

I suppose we could set the expected version manually?

```nix
passthru.tests.version = testers.testVersion {
  package = tmux-sessionizer;
  version = "0.4.0";
};
```
