From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Thu, 04 Apr 2024 09:20:55 +0000
Message-ID: <284010.rc1551308254@nixpkgs.nixlore.dev>
In-Reply-To: <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1551308254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +    "--skip=test_save_conflicting_item"
> +    "--skip=test_setting_language_when_saving_as_single_file_worktree"
> +    "--skip=test_window_edit_state"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/Zed $out/bin/zed-stable
> +    ln -s $out/bin/zed-stable $out/bin/zed

```suggestion
    mv $out/bin/Zed $out/bin/zed
```
This doesn't seem to be an upstream convention to do this.
