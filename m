From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Mon, 02 Mar 2026 21:31:45 +0000
Message-ID: <385735.rc2874762510@nixpkgs.nixlore.dev>
In-Reply-To: <385735.rc2870603625@nixpkgs.nixlore.dev>
References: <385735@nixpkgs.nixlore.dev> <385735.rc2870603625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385735#discussion_r2874762510
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      ];
> +      genericName = "pathplanner";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace linux/my_application.cc \
> +      --replace-fail "images/icon.ico" "$out/app/pathplanner/data/flutter_assets/images/icon.ico"

I guess not, without that it gives this error in the console:
```
(pathplanner:3869817): Gtk-WARNING **: 14:29:43.638: Error loading icon from file 'images/icon.ico':
        Failed to open file “images/icon.ico”: No such file or directory
 ```
 I'll add a comment
