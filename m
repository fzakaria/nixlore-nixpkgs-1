From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 22:54:54 +0000
Message-ID: <361114.rc1866737375@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2474102193@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2474102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866737375
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +    `postLink` (String, _optional_)
> +
> +    : Command to run after (re-)linking. Since links are first created in a temporary directory, `postLink` can be used to remove or add files that will be copied to the output path (for example, when some files need to be excluded from the linked result).
> +
> +    `exec` (String)
> +
> +    : Command to run.

Is there much reason to have this as an option? As this is outputting a script, shouldn't you be able to just have follow up commands for it? i.e.,

```nix
  postInstall = ''
    writable-dir-wrapper
    do-some more --stuff
 '';
```
