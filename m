From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Sat, 18 Jan 2025 07:26:06 +0000
Message-ID: <373562.rc1920999417@nixpkgs.nixlore.dev>
In-Reply-To: <373562.rc1920990601@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.rc1920990601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1920999417
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    writers.writeNu "datadirs"
> +      # nu
> +      ''
> +        $env.XDG_DATA_DIRS
> +        | split row ":"
> +        | filter { $"($in)/gir-1.0" | path exists }
> +        | str join ":"
> +      '';

Kind of. Environment variables are secured by Nix sandbox, but this hard-codes library paths to one that are used in build time. However, I am unsure how to get those directories in runtime, and this seems like a bug that should be handled by upstream.
