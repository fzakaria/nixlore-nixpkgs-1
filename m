From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sun, 13 Oct 2024 23:31:22 +0000
Message-ID: <340215.rc1798622189@nixpkgs.nixlore.dev>
In-Reply-To: <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev> <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#discussion_r1798622189
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +      ]
> +    } \
> +      $out/bin/shadps4
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater {
> +    tagPrefix = "v";
> +  };

Gah.

1. Misread the tag format, they're using `v.X.Y.Z` (note the extra `.` immediately after the v)
2. *This* popped up earlier today:
  ![image](https://github.com/user-attachments/assets/c3b316a9-3bc1-4d3e-877d-400a83eef7ab)

So:

```suggestion
  passthru.updateScript = unstableGitUpdater {
    tagFormat = "v.*";
    tagPrefix = "v.";
  };
```
