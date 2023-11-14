From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Tue, 14 Nov 2023 07:18:03 +0000
Message-ID: <267189.c1809660530@nixpkgs.nixlore.dev>
In-Reply-To: <267189@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#issuecomment-1809660530
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally I think it would be okay to have this, though I'd like to know more about what motivated this and the use cases.

Hey @infinisil , I'm thinking of two use cases:


# Styled trace messages

![image](https://github.com/NixOS/nixpkgs/assets/5737016/6038800a-6944-4adb-a2e5-b9f4edb59ff8)



# Styled shell scripts

![image](https://github.com/NixOS/nixpkgs/assets/5737016/a2b61511-7819-4756-a357-fe92232bc1a4)


For the latter, the best **current alternative** is to use `pkgs.ansi`:

![image](https://github.com/NixOS/nixpkgs/assets/5737016/bc015844-11a1-4e02-8c8f-aaa3ad2c2d3b)


I think, having `lib.ansi`, is a better approach. It is much more convenient than thinking about the `-e` for `echo` and the hard to read `$(ansi red)$(ansi bold)` command.

Limiting the functionality of `lib.ansi` to basic colors and basic style attributes should be more than enough for now. I have no strong opinion regarding the background color, but it's a simple win and people might want to use it.


PS: Last but not least, this interface can also be used to disable ansi escape sequences based on environment variables (such as `$TERM`).
