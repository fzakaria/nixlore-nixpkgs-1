From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Mon, 09 Dec 2024 09:53:29 +0000
Message-ID: <361364.rc1875683859@nixpkgs.nixlore.dev>
In-Reply-To: <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1875683859
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,63 +1,90 @@
> [...]
> +      --replace-fail "systemd-inhibit" "${lib.getExe' systemd "systemd-inhibit"}"
> +
> +    substituteInPlace src/hhd/plugins/overlay/x11.py \
> +      --replace-fail "lsof" "${lib.getExe lsof}"
> +
> +    substituteInPlace src/hhd/plugins/plugin.py \
> +      --replace-fail '"id"' '"${lib.getExe' coreutils "id"}"'
> +  '';

```suggestion
    substituteInPlace src/hhd/plugins/plugin.py \
      --replace-fail '"id"' '"${lib.getExe' coreutils "id"}"'
    substituteInPlace src/hhd/plugins/overlay/power.py \
      --replace-fail '"efibootmgr"' '"${lib.getExe' efibootmgr "id"}"'
  '';
```

[This file](https://github.com/hhd-dev/hhd/blob/c664e1530301a893648e6b09b6d1bc7b41568197/src/hhd/plugins/overlay/power.py) uses both efibootmgr and systemctl. Only suggesting efibootctl since systemctl seems to already be in `handheld-daemon`'s path
