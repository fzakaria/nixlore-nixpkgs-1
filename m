From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Sat, 18 Jan 2025 06:43:26 +0000
Message-ID: <373562.rc1920990601@nixpkgs.nixlore.dev>
In-Reply-To: <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1920990601
X-GitHub-Login: JohnRTitor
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

As I understand this, this just gets `XDG_DATA_DIRS` at build time and extracts the needed paths from there and puts it in the file?

So this depends on builder's XDG_DATA_DIRS info? Isn't that impure/not reproducible?
