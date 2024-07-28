From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.nose3: drop
Date: Sun, 28 Jul 2024 23:07:33 +0000
Message-ID: <330741.rc1694354856@nixpkgs.nixlore.dev>
In-Reply-To: <330741.rc1694354297@nixpkgs.nixlore.dev>
References: <330741@nixpkgs.nixlore.dev> <330741.rc1694354297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330741#discussion_r1694354856
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
> @@ -34,30 +35,44 @@ python.pkgs.buildPythonApplication rec {
> [...]
>        Gixy is a tool to analyze Nginx configuration.
>        The main goal of Gixy is to prevent security misconfiguration and automate flaw detection.
>      '';
>      homepage = "https://github.com/yandex/gixy";
> -    license = licenses.mpl20;
> -    maintainers = [ maintainers.willibutz ];
> -    platforms = platforms.unix;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

See https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688547936 for my (and others’) thoughts on that. (If `sourceProvenance = [ lib.sourceTypes.fromSource ];` is redundant, so is `sourceProvenance = [ lib.sourceTypes.fromSource lib.sourceTypes.binaryNativeCode ];` and arguably even `sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];`, not to mention `license = lib.licenses.free;` which nobody would argue for dropping.)
