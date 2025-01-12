From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: update and fix hash
Date: Sun, 12 Jan 2025 19:34:16 +0000
Message-ID: <372987.c2585890060@nixpkgs.nixlore.dev>
In-Reply-To: <372987@nixpkgs.nixlore.dev>
References: <372987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372987#issuecomment-2585890060
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to reproduce the issue. Are you sure that you're using the Composer with the patch? I can see that it is only available on `nixpkgs-unstable` (https://nixpkgs-tracker.ocfox.me/?pr=372696).

Here's my complete terminal log:

```
❯ nix shell github:NixOS/nixpkgs/nixpkgs-unstable#phpPackages.composer
❯ composer --version
Composer version 2.8.4 2024-12-11 11:57:47
PHP version 8.3.15 (/nix/store/5vbvzfwnisybmm4kria458l0yk0sclb1-php-with-extensions-8.3.15/bin/php)
Run the "diagnose" command to get more detailed diagnostics output.
❯ rm -rf vendor0 vendor1
❯ composer --no-cache --quiet install
❯ mv vendor vendor0
❯ composer --no-cache --quiet install
❯ mv vendor vendor1
❯ diffoscope --exclude-directory-metadata recursive vendor0 vendor1
❯
```

Let me know if you have the same result.
