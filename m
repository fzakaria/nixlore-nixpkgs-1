From: "2zqa" <2zqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Fri, 20 Jun 2025 20:41:17 +0000
Message-ID: <373955.rc2159636978@nixpkgs.nixlore.dev>
In-Reply-To: <373955.rc2034495443@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev> <373955.rc2034495443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#discussion_r2159636978
X-GitHub-Login: 2zqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    makeDesktopItem
> +    {
> +      name = pname;
> +      exec = pname;
> +      icon = "simplenote";
> +      description = "The simplest way to keep notes";
> +    }
> +  ];

We can take the fields defined in [electron-builder.json](https://github.com/Automattic/simplenote-electron/blob/trunk/electron-builder.json#L88-L96) from the source repository for this:

```suggestion
  desktopItems = [
    makeDesktopItem
    {
      name = pname;
      exec = pname;
      icon = "simplenote";
      description = "The simplest way to keep notes";
      categories = [ "Utility" ];
    }
  ];
```

Upon second thought, when checking [make-desktopitem/default.nix file](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/make-desktopitem/default.nix), it appears `description` should be `comment`. I propose we use the following snippet:

```suggestion
  desktopItems = [
    makeDesktopItem
    {
      name = pname;
      exec = pname;
      icon = "simplenote";
      genericName = "Note Taking Application";
      comment = "Simplenote for Linux";
      categories = [ "Utility" ];
      startupNotify = true;
    }
  ];
```
