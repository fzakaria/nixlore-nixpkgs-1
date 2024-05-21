From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/stalwart-mail: Add test for server version >= 0.7
Date: Tue, 21 May 2024 14:30:47 +0000
Message-ID: <313096.rc1608439984@nixpkgs.nixlore.dev>
In-Reply-To: <313096.patch.4c626c52b7e0@nixpkgs.nixlore.dev>
References: <313096@nixpkgs.nixlore.dev> <313096.patch.4c626c52b7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313096#discussion_r1608439984
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart-mail.nix b/nixos/tests/stalwart-mail.nix
> @@ -1,122 +1,147 @@
> [...]
> +            storage.directory = "in-memory";
> +
> +            session.rcpt.directory = "'in-memory'";
> +            queue.outbound.next-hop = "'local'";
> +
> +            directory."in-memory" = {
> +              type = "memory";
> +              # TODO: Remove backwarts compatibility as soon as we drop legacy version 0.6.0

backwards*
