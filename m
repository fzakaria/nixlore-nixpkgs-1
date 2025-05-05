From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: init at 0.5.0-rc.5; nixos/matrix-continuwuity: init
Date: Mon, 05 May 2025 07:14:25 +0000
Message-ID: <400637.rc2072944065@nixpkgs.nixlore.dev>
In-Reply-To: <400637.patch.c878ad10fbe9@nixpkgs.nixlore.dev>
References: <400637@nixpkgs.nixlore.dev> <400637.patch.c878ad10fbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400637#discussion_r2072944065
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/continuwuity.nix b/nixos/modules/services/matrix/continuwuity.nix
> @@ -0,0 +1,265 @@
> [...]
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_UNIX"
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;

> RestrictSUIDSGID=
>
>    Takes a boolean argument. If set, any attempts to set the set-user-ID (SUID) or set-group-ID (SGID) bits on files or directories will be denied (for details on these bits see inode(7)). As the SUID/SGID bits are mechanisms to elevate privileges, and allow users to acquire the identity of other users, it is recommended to restrict creation of SUID/SGID files to the few programs that actually require them. Note that this restricts marking of any type of file system object with these bits, including both regular files and directories (where the SGID is a different meaning than for files, see documentation). This option is implied if DynamicUser= is enabled. Defaults to off.

```suggestion
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
```
