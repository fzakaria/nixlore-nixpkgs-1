From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Sat, 27 Jan 2024 18:26:33 +0000
Message-ID: <283860.rc1468546877@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1468224743@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1468224743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468546877
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  installPhase = let
> +    wrapperArgs = lib.concatMapStringsSep " " (flag: "--add-flags ${lib.escapeShellArg flag}") [
> +      "-client"
> +      "--add-modules"
> +      "javafx.swing,javafx.controls,javafx.graphics"
> +      "-classpath"
> +      "'${placeholder "out"}/libexec/*'" # single-quotes to protect '*' from the shell

Yes, that would work, but IMHO this is starting to get a bit over-engineered? How do you like this new revision? It's quite explicit and contains (I believe) the minimum required shell cleverness.
