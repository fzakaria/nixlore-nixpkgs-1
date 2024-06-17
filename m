From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysmenu: init at unstable-2024-06-13
Date: Mon, 17 Jun 2024 00:06:54 +0000
Message-ID: <320387.rc1642019060@nixpkgs.nixlore.dev>
In-Reply-To: <320387.patch.5a2f8d17cf51@nixpkgs.nixlore.dev>
References: <320387@nixpkgs.nixlore.dev> <320387.patch.5a2f8d17cf51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320387#discussion_r1642019060
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysmenu/package.nix b/pkgs/by-name/sy/sysmenu/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    install -Dm755 sysmenu $out/bin/sysmenu
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Simple program launcher written in gtkmm 4";

I think the only thing that matters here is that this program uses GTK4
```suggestion
    description = "Simple program launcher using GTK4";
```
