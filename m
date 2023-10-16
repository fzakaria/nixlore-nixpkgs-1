From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncrclone: init at unstable-2023-03-23
Date: Mon, 16 Oct 2023 15:23:40 +0000
Message-ID: <261425.rc1360853773@nixpkgs.nixlore.dev>
In-Reply-To: <261425.patch.05e563196114@nixpkgs.nixlore.dev>
References: <261425@nixpkgs.nixlore.dev> <261425.patch.05e563196114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261425#discussion_r1360853773
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncrclone/package.nix b/pkgs/by-name/sy/syncrclone/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pythonImportsCheck = [
> +    "syncrclone"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Bidirectional sync tool for rclone";
> +    homepage = "https://github.com/Jwink3101/syncrclone";
> +    changelog = "https://github.com/Jwink3101/syncrclone/blob/master/docs/changelog.md";

```suggestion
    changelog = "https://github.com/Jwink3101/syncrclone/blob/${src.rev}/docs/changelog.md";
```

(In this case I suggest you to use `rec` right after `python3.pkgs.buildPythonApplication `)
