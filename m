From: "Aylur" <Aylur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Sun, 19 Jan 2025 10:50:52 +0000
Message-ID: <373562.rc1921525044@nixpkgs.nixlore.dev>
In-Reply-To: <373562.rc1920990601@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.rc1920990601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1921525044
X-GitHub-Login: Aylur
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

It is very much a hack.
I could not find a way to reference the `gir-1.0` paths at runtime so I ended up doing this. It is only polluted at build time with references to glib based libraries and even if something leaks into it from the outside environment it does not have any effect as this is only used to generate types for LSPs. It does not have an effect at runtime.
