From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Wed, 09 Apr 2025 10:06:16 +0000
Message-ID: <390039.rc2035025220@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2032717057@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2032717057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2035025220
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    description = "File Manager, File/Directory Compare";
> +    longDescription = ''
> +      SmartSynchronize is a dual-pane, keyboard-centric, multi-platform file manager.
> +      It also is known for its file compare, directory compare and file merge.
> +      SmartSynchronize is free to use for active Open Source developers and users from academic institutions.
> +    '';
> +    homepage = "https://www.syntevo.com/smartsynchronize/";
> +    changelog = "https://www.syntevo.com/smartsynchronize/changelog-4.6.txt";

Just do the following:

```suggestion
    changelog = "https://www.syntevo.com/smartsynchronize/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
```
