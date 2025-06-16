From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Mon, 16 Jun 2025 08:57:47 +0000
Message-ID: <416733.rc2149411485@nixpkgs.nixlore.dev>
In-Reply-To: <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2149411485
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  patches = [
> +    # Add missing arginfo to surpress the warning
> +    # https://github.com/systemd/php-systemd/issues/9
> +    (fetchpatch {
> +      url = "https://github.com/systemd/php-systemd/pull/8/commits/0f25ec9aab7747e85445a48213020ea6adda3658.diff";
> +      hash = "sha256-SNRYDRxaeP9LlHxfZOak0OSqZ3AJA+I9Ln0k+yO0DvE=";
> +    })
> +    # Define SD_JOURNAL_SUPPRESS_LOCATION so that the php source code location is used, instead of the c one

```suggestion
    # Define SD_JOURNAL_SUPPRESS_LOCATION so that the php source code location is used, instead of the C one
```
