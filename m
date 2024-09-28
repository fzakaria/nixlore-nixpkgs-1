From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Sat, 28 Sep 2024 17:28:28 +0000
Message-ID: <344300.c2380841646@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-2380841646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I followed this guide and got stuck with some permission problems. inside my container based setup, the database user and owner of the tables was `postgres`. however in the nixos module, it's `immich` by default.

if you come across this issue, you can run this command on your db dump:
`sed -i 's/OWNER TO postgres/OWNER TO immich/g' ./immich-final.sql`

after that, it worked like a charm and all my images, users, faces etc popped up with no issues :)

thanks for writing up this guide!!
