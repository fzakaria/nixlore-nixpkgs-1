From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Sun, 19 Jan 2025 11:46:33 +0000
Message-ID: <373562.rc1921535242@nixpkgs.nixlore.dev>
In-Reply-To: <373562.rc1920990601@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.rc1920990601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1921535242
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

Looks like `$XDG_DATA_DIRS` has `$out/share` in runtime of ags, you could just access it and look for `gir-1.0` there in the same place where you access `$NIX_GI_DIRS`. During the build, I could do a symlinkJoin and put the result of it to the `$out/share`.
