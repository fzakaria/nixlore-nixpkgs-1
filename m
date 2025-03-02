From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.1.0 -> 25.3.1
Date: Sun, 02 Mar 2025 13:27:33 +0000
Message-ID: <386354.rc1976628381@nixpkgs.nixlore.dev>
In-Reply-To: <386354.patch.eb70fb9dc072@nixpkgs.nixlore.dev>
References: <386354@nixpkgs.nixlore.dev> <386354.patch.eb70fb9dc072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386354#discussion_r1976628381
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -77,10 +78,14 @@ let
> [...]
> +        x86_64-linux = "sha256-71OaB2UjqBaPXATx+KW5U+66puh93yRkZFzyqh/YNOA=";
> +        # aarch64-linux = "sha256-j7BFAKXi+TKIlmHBjbx6rwaKuAo6gnOlv6FV8rnlld0=";
> +        # aarch64-darwin = "sha256-YpUQYOLJHYxWuE6ToLFkXWEloAau9bLBvdbpNh8jRZQ=";
> +        # x86_64-darwin = "sha256-AioO82Y6mK0blSQRhhZZtWmduUcYwyVAewcXEVClJUg=";
> +        # x86_64-linux = lib.fakeHash;
> +        aarch64-linux = lib.fakeHash;
> +        aarch64-darwin = lib.fakeHash;
> +        x86_64-darwin = lib.fakeHash;

Try these

```suggestion
        aarch64-linux = "sha256-RoTQAfKtj61ten/+NLrLAxpAohKspyG+4vZhSdPn+14=";
        aarch64-darwin = "sha256-0mC497MDxrFBO/kNiQmVYK6mSHtTBCCTyelxJKwTkD8=";
        x86_64-darwin = "sha256-5l2V0wCpsJk8XwNuzMDn/PI2vdIPxu3FASr3bNtmAMU=";
```
