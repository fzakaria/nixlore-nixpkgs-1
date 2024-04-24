From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: init at 0.27.0
Date: Wed, 24 Apr 2024 18:27:16 +0000
Message-ID: <306589.rc1578339096@nixpkgs.nixlore.dev>
In-Reply-To: <306589.patch.9507e176ae0a@nixpkgs.nixlore.dev>
References: <306589@nixpkgs.nixlore.dev> <306589.patch.9507e176ae0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306589#discussion_r1578339096
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    rm update_test.go # uses network
> +    rm config/path_test.go # gets confused by build env
> +    rm lock/lock_test.go # needs ping
> +    rm preventsleep/caffeinate_test.go # communicates with dbus
> +    rm priority/ioprio_test.go # IDK
> +    rm restic/downloader_test.go # uses network
> +    rm schedule/schedule_test.go # uses systemctl
> +    rm util/tempdir_test.go # gets confused by build env

```suggestion
    rm util/tempdir_test.go # uses absolute paths that don't exist in build env
```
