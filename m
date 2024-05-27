From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Mon, 27 May 2024 17:07:40 +0000
Message-ID: <315139.rc1616273991@nixpkgs.nixlore.dev>
In-Reply-To: <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev> <315139.patch.0888dbc7fbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#discussion_r1616273991
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    mkdir -p $out/share/applications
> +    cp $desktopItem/share/applications/*.desktop $out/share/applications
> +    substituteInPlace $out/share/applications/*.desktop --subst-var out
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = "Finamp";
> +    exec = "@out@/bin/finamp";

```suggestion
    exec = "finamp";
```

I think you can just use `"finamp"` here, since upon installation it will be in the PATH.

This would also remove line 45 (`substituteInPlace`).
