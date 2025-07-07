From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix cross compilation
Date: Mon, 07 Jul 2025 14:55:03 +0000
Message-ID: <423089.rc2190333233@nixpkgs.nixlore.dev>
In-Reply-To: <423089.patch.c514f72fb972@nixpkgs.nixlore.dev>
References: <423089@nixpkgs.nixlore.dev> <423089.patch.c514f72fb972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423089#discussion_r2190333233
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -13,6 +14,24 @@
> [...]
> +      (
> +        {
> +          "x86_64" = "x64";
> +          "i686" = "x86";
> +          "arm" = "arm";
> +          "aarch64" = "arm64";
> +        }
> +        .${platform.parsed.cpu.name} or (throw "no chromium Rosetta Stone entry for cpu: ${name}")

```suggestion
        .${name} or (throw "no chromium Rosetta Stone entry for cpu: ${name}")
```
