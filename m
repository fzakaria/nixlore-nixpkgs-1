From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Add passthru.updateScript
Date: Thu, 12 Jun 2025 15:40:25 +0000
Message-ID: <416072.rc2143092579@nixpkgs.nixlore.dev>
In-Reply-To: <416072.patch.9592011964bc@nixpkgs.nixlore.dev>
References: <416072@nixpkgs.nixlore.dev> <416072.patch.9592011964bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416072#discussion_r2143092579
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
> @@ -11,18 +11,17 @@
> [...]
>    pname = "1password";
>  
> -  versions = builtins.fromJSON (builtins.readFile ./versions.json);
> -  hostOs = if stdenv.hostPlatform.isLinux then "linux" else "darwin";
> -  version = versions."${channel}-${hostOs}" or (throw "unknown channel-os ${channel}-${hostOs}");
> +  hostOs = stdenv.hostPlatform.parsed.kernel.name;
> +  hostArch = stdenv.hostPlatform.parsed.cpu.arch;
> +  sources = builtins.fromJSON (builtins.readFile ./sources2.json);

```suggestion
  sources = builtins.fromJSON (builtins.readFile ./sources.json);
```

From debugging?
