From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 19 Jan 2024 15:42:12 +0000
Message-ID: <276866.rc1459224131@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1459224131
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,556 @@
> [...]
> +          in
> +          {
> +            "bupstash-${name}-${repo.kind}-${hash}" = {
> +              description = ''
> +                Job for the ${name} bupstash backup, using ${
> +                  if repo.kind == "uri" then "the repository '${repo.uri}'" else "the command '${repo.command}'"
> +                }.
> +              '';

Let's reference upstream documentation where it is useful.

```
    documentation = [
      "man:bupstash-put(1)"
      "https://bupstash.io/doc/man/bupstash-put.html"
    ];
