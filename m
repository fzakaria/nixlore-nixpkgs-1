From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Mon, 26 Aug 2024 12:27:26 +0000
Message-ID: <337284.rc1731168568@nixpkgs.nixlore.dev>
In-Reply-To: <337284.patch.43d0f16226c8@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev> <337284.patch.43d0f16226c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#discussion_r1731168568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -1,87 +1,144 @@
> [...]
>      numpy
>      openpyxl
> -  ] ++ lib.optionals gui [ tkinter ];
> -
> -  # arelle-gui is useless without gui dependencies, so delete it when !gui.
> -  postInstall =
> -    lib.optionalString (!gui) ''
> -      find $out/bin -name "*arelle-gui*" -delete

I did make an attempt to fix the packages as part of ZHF, where I changed this:

```diff
-      find $out/bin -name "*arelle-gui*" -delete
+      find $out/bin -name "*arelleGUI*" -delete
```

If that doesn't get the job done (might not get rid of unneeded runtime deps?), then it's fine to just drop the headless variation.
