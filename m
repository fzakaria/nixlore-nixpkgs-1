From: "Mickael-Roger" <Mickael-Roger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substitue-all-files: Change the separator from \0 to \n.
Date: Mon, 30 Oct 2023 18:08:44 +0000
Message-ID: <263834.c1785782207@nixpkgs.nixlore.dev>
In-Reply-To: <263834@nixpkgs.nixlore.dev>
References: <263834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263834#issuecomment-1785782207
X-GitHub-Login: Mickael-Roger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got your point about the filename that could contains '\n' (Even if that's very uncommon).

What about replacing `echo -ne "${lib.concatStringsSep "\\0" args.files}"` with `echo -ne "${lib.concatStringsSep "\\0./" args.files}"`, this could solve both the actual bug and still work with filename that contains '\n'
