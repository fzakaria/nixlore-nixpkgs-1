From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 23:04:03 +0000
Message-ID: <276866.rc1459957097@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1459223165@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1459223165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459957097
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +      builtins.map
> +        (
> +          repo:
> +          let
> +            hash = builtins.hashString "sha1" (if repo.kind == "uri" then repo.uri else repo.command);
> +          in
> +          {
> +            "bupstash-${name}-${repo.kind}-${hash}" = {

The easiest way is to change `job.repositories` from a list to an attrset and use the key instead of the hash
