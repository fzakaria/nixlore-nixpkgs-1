From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 19:32:28 +0000
Message-ID: <270727.rc1409776289@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408920284@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408920284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409776289
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,198 @@
> [...]
> +                    )
> +            paths[target] = composefs_path
> +            add_leading_directories(target, attrs, paths)
> +
> +    composefs_dump = ["/ 4096 40755 1 0 0 0 0.0 - - -"]  # Root directory
> +    for key in sorted(paths):
> +        composefs_path = paths[key]
> +        eprint(composefs_path.path)

Yes this is similar to makeInitrdNg where it prints all the paths it is including. Somewhere between debugging and just informing the user that these files are added to /etc when they build the image.
