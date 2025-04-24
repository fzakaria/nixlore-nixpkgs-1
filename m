From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardened: disable io_uring
Date: Thu, 24 Apr 2025 21:12:25 +0000
Message-ID: <401557.rc2059239040@nixpkgs.nixlore.dev>
In-Reply-To: <401557.patch.2a9f1bf0be36@nixpkgs.nixlore.dev>
References: <401557@nixpkgs.nixlore.dev> <401557.patch.2a9f1bf0be36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401557#discussion_r2059239040
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -110,6 +110,9 @@ in
>      # Disable ftrace debugging
>      boot.kernel.sysctl."kernel.ftrace_enabled" = mkDefault false;
>  
> +    # Disable io_uring, a large source of security vulnerabilities

```suggestion
    # Disable io_uring, a large source of security vulnerabilities
    # https://security.googleblog.com/2023/06/learnings-from-kctf-vrps-42-linux.html
```
At least we should put a link to the source of the suggestion here.
