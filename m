From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2: build with libedit
Date: Tue, 21 Jan 2025 13:40:28 +0000
Message-ID: <375517.r2564666921@nixpkgs.nixlore.dev>
In-Reply-To: <375517@nixpkgs.nixlore.dev>
References: <375517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375517#pullrequestreview-2564666921
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this contribution and welcome to the nixpkgs!

On a first glance, this change looks good to me. I have compared the `icinga2` package before and after this PR below. Afterwards, `icinga2 console` allowed a more human-friendly interaction.

I would not over complicate this by excluding this for the `icinga2-agent` package, because _sometimes_ using the `icinga2 console` on an agent node comes in handy.
```
$ # Before
$ git rev-parse HEAD
e1996d7bdaf4eafdb85690079b9e02b25dc14e4f
$ nix-build -A icinga2
/nix/store/ilxl6qn748vv26dcl0gj9wfx0dyaa2gb-icinga2-2.14.3
$ ./result/bin/icinga2 console
Icinga 2 (version: r2.14.3-1)
Type $help to view available commands.
<1> => x = 23
null
<2> => ^[[A^[[A^[[A
       ^
syntax error, unexpected invalid token, expecting end of file
<3> => # arrow up does not work ,_,
null
```
```
# Afterwards
$ git rev-parse HEAD
4b2ebc71011b8110c4b968d025b4bb0580885190
$ nix-build -A icinga2
/nix/store/3fx3h6rclrxx18sycrnrwg472d3d358p-icinga2-2.14.3
$ ./result/bin/icinga2 console
Icinga 2 (version: r2.14.3-1)
Type $help to view available commands.
<1> => x = 23
null
<2> => x = 23
null
<3> => # pasting this as plaintext is questionable, but the line above was created via arrow-up
```
However, as I am not a package maintainer for `icinga2`, I would love to hear another feedback from @dasJ or someone else from Helsinki Systems.

Reviewed-by: oxzi <oxzi@users.noreply.github.com>
