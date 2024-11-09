From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Don't use rounds for ed25519 in example
Date: Sat, 09 Nov 2024 21:44:10 +0000
Message-ID: <337698.rc1835532015@nixpkgs.nixlore.dev>
In-Reply-To: <337698.patch.07d609e1e260@nixpkgs.nixlore.dev>
References: <337698@nixpkgs.nixlore.dev> <337698.patch.07d609e1e260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337698#discussion_r1835532015
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -269,7 +269,7 @@ in
>            ];
>          example =
>            [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; rounds = 100; openSSHFormat = true; }

```suggestion
          [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; openSSHFormat = true; }
```
Given this is also a host key, the same applies?
