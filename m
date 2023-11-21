From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] papirus-icon-theme: 20230901 -> 20231101
Date: Tue, 21 Nov 2023 15:43:43 +0000
Message-ID: <264845.c1821175678@nixpkgs.nixlore.dev>
In-Reply-To: <264845@nixpkgs.nixlore.dev>
References: <264845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264845#issuecomment-1821175678
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `deepin.deepin-icon-theme` currently builds successfully on the master branch. However, attempting to build it with the changes in this PR results in the following error:
> 
> ```
> gtk-update-icon-cache: Failed to open file /nix/store/xm0c8fg4x9lcr6pbhg7zyx295br2dxv0-deepin-icon-theme-2023.04.03/share/icons/hicolor/.icon-theme.cache : Permission denied
> /nix/store/ppy5gm6r676chda5ig5xgbhr8sb3rfap-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
> ```

`deepin-icon-themes` should not update the icon cache of all icon themes in `$out/share/icons/` after the fix up phase, because at this moment the directories of the parent themes have already been linked there, and they are not writable. So it fails to update the cache of the hicolor icon theme. hicolor is just being added as a parent theme of papirus, which is a parent theme of some of the deepin icon themes.
