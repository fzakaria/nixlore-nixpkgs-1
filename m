From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Mon, 11 Nov 2024 08:42:18 +0000
Message-ID: <355010.rc1836142739@nixpkgs.nixlore.dev>
In-Reply-To: <355010.patch.68d964338895@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.patch.68d964338895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1836142739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -26,6 +26,15 @@ let
>      INSERT INTO sth (id) VALUES (1);
>      CREATE TABLE xmltest ( doc xml );
>      INSERT INTO xmltest (doc) VALUES ('<test>ok</test>'); -- check if libxml2 enabled
> +    -- check if hardening gets relaxed
> +    CREATE EXTENSION plv8;
> +    DO $$
> +      let xs = [];
> +      for (let i = 0, n = 4000000000; i < n; i++) {

Perhaps this is too large:
```
$ nix shell nixpkgs#nodejs -c node
Welcome to Node.js v20.18.0.
Type ".help" for more information.
> let xs = [];
undefined
>       for (let i = 0, n = 4000000000; i < n; i++) {
...           xs.push(Math.round(Math.random() * n))
...       }



#
# Fatal error in , line 0
# Fatal JavaScript invalid size error 169220804 (see crbug.com/1201626)
#
#
#
#FailureMessage Object: 0x7ffc466304e0
----- Native stack trace -----

 1: 0xcb0d45  [node]
 2: 0x1b620aa V8_Fatal(char const*, ...) [node]
 3: 0x106cec0 v8::internal::FactoryBase<v8::internal::Factory>::NewWeakFixedArrayWithMap(v8::internal::Map, int, v8::internal::AllocationType) [node]
 4: 0x1235711  [node]
 5: 0x12485cd  [node]
 6: 0x14d51b6 v8::internal::Runtime_GrowArrayElements(int, unsigned long*, v8::internal::Isolate*) [node]
 7: 0x7fee868d9ef6 
fish: Job 1, 'nix shell nixpkgs#nodejs -c node' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
Also, it turns out a sum function is not a thing in JS, we will want something like:
```
xs.reduce((acc, x) => acc + x, 0)
```
