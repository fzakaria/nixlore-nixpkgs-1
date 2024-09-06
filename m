From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Fri, 06 Sep 2024 08:45:23 +0000
Message-ID: <308700.c2333554980@nixpkgs.nixlore.dev>
In-Reply-To: <308700@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#issuecomment-2333554980
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Even worse, two pitfalls when configuring pgbouncer that were previously caught with assertions are now gone and people will find out at runtime.

If you are talking about pgbouncer-exporter assertions in prometheus module, I think these are a bad design. The evaluated configuration is not necessarily the one being monitored. It’s OK to delay some issues until run time if we can’t check for them at evaluation time (or it’s not possible to do that efficiently).

>RFC42 encourages to use freeform modules, i.e. predefined options for type-checking and defaults in e.g. the manual.

That’s not how I understand [RFC42 Part 2](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-1), but I may be wrong here. I agree that we should add common predefined settings for the pgbouncer module. I didn’t do that initially (https://github.com/NixOS/nixpkgs/pull/308700#discussion_r1600285914), but I’ll add these in a subsequent PR soon, in particular, `listen_addr`, `listen_port` and `unix_socket_dir` (since we are using these in the configuration and these are the most basic options for pgbouncer setup).
