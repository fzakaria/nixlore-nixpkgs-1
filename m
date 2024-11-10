From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 10 Nov 2024 15:00:53 +0000
Message-ID: <344925.rc1835716773@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1835714902@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1835714902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1835716773
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -623,7 +623,46 @@ in
> [...]
> +              "AF_NETLINK" # used for network interface enumeration
> +              "AF_UNIX"
> +            ];
> +            RestrictNamespaces = true;
> +            RestrictRealtime = true;
> +            RestrictSUIDSGID = true;
> +            SystemCallArchitectures = "native";
> +            SystemCallFilter = [

I think if the system call filter is the issue, you should see an error in the kernel log (or auditd, I'm not entirely sure).

But given that this is v8, there might be another problem: can you try setting `MemoryDenyWriteExecute` to false?
