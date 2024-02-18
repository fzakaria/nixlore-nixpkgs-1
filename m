From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.48.0 -> 0.51.0
Date: Sun, 18 Feb 2024 13:21:29 +0000
Message-ID: <279591.c1951324867@nixpkgs.nixlore.dev>
In-Reply-To: <279591@nixpkgs.nixlore.dev>
References: <279591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279591#issuecomment-1951324867
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279591` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package failed to build:

- erlang-ls

I get the following test failures when trying to build locally:
```
%%% els_parser_SUITE ==> map_comprehensions: SKIPPED
%%% els_parser_SUITE ==> {tc_user_skip,"Map comprehensions are only supported from OTP 26"}

%%% els_parser_SUITE ==> maybe_expr: FAILED
%%% els_parser_SUITE ==> 
Failure/Error: ?assertMatch([ # { id := 'X' } , # { id := 'Y' } ], parse_find_pois ( Text1 , variable ))
  expected: = [ # { id := 'X' } , # { id := 'Y' } ]
       got: []
      line: 492
....
%%% els_parser_macros_SUITE: ...........
%%% els_parser_macros_SUITE ==> macro_guards: FAILED
%%% els_parser_macros_SUITE ==> 
Failure/Error: ?assertMatch([ # { id := 'Expr' } , # { id := 'Guard1' } , # { id := 'Guard2' } ], parse_find_pois ( Text2 , variable ))
  expected: = [ # { id := 'Expr' } , # { id := 'Guard1' } , # { id := 'Guard2' } ]
       got: []
      line: 240

%%% els_parser_macros_SUITE ==> macro_as_case_clause: FAILED
%%% els_parser_macros_SUITE ==> 
Failure/Error: ?assertMatch([ # { id := { 'M1' , 1 } } , # { id := { 'M2' , 1 } } ], parse_find_pois ( Text1 , macro ))
  expected: = [ # { id := { 'M1' , 1 } } , # { id := { 'M2' , 1 } } ]
       got: []
      line: 249

%%% els_progress_SUITE: ...
```
