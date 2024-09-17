From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 10:00:57 +0000
Message-ID: <309025.rc1762921205@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#discussion_r1762921205
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -133,6 +133,7 @@ in
>          enable = true;
>  
>          authorizedKeysFiles = [ "${keysDirectory}/%u_${keyType}.pub" ];
> +        authorizedKeysInHomedir = false;  # working around #325610

I'm inclined to just drop this, since the VM is not dependent on SSH to change the config, and it's supposed to be minimal.

```suggestion
        authorizedKeysInHomedir = false;
```

@Gabriella439 do you agree?
