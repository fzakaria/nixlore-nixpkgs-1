From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] f2: 2.0.3 -> 2.1.1
Date: Sat, 17 May 2025 18:05:41 +0000
Message-ID: <407252.rc2094179698@nixpkgs.nixlore.dev>
In-Reply-To: <407252.patch.74453f2ad0db@nixpkgs.nixlore.dev>
References: <407252@nixpkgs.nixlore.dev> <407252.patch.74453f2ad0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407252#discussion_r2094179698
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
> @@ -4,23 +4,23 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X=main.Version=${version}"
> +    "-X=github.com/ayoisaiah/f2/v2/app.VersionString=${finalAttrs.version}"
>    ];
>  
>    # has no tests

Sorry, late to the party.

This package has tests now and some of them do not pass:
```
f2> --- FAIL: TestCustomSort (0.01s)
f2>     --- FAIL: TestCustomSort/sort_dng_files_by_time_variable (0.00s)
f2>         find_test.go:274: Failed to initialise exiftool: error when executing command: exec: "exiftool": executable file not found in $PATH
```

It would be good to enable tests and fix those failing ones.

Adding an update script is another potential improvement.
