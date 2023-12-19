From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Tue, 19 Dec 2023 00:33:33 +0000
Message-ID: <272088.rc1430781823@nixpkgs.nixlore.dev>
In-Reply-To: <272088.rc1425949151@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev> <272088.rc1425949151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#discussion_r1430781823
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
> @@ -1,11 +1,63 @@
> [...]
> +  unionOfDisjoints = lib.fold unionOfDisjoint {};
> +
> +  addTests = name: drv: let
> +    inherit (drv) scriptName;
> +    scriptPath = "share/mpv/scripts/${scriptName}";
> +    fullScriptPath = "${drv}/${scriptPath}";
> +
> +  in recursiveUpdate drv { passthru.tests = unionOfDisjoints [

That's what I first tried, but was having issues; I don't recall what exactly was the problem, so I'll try again.
