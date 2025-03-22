From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beam27Packages.elixir : mix help failed
Date: Sat, 22 Mar 2025 13:02:22 +0000
Message-ID: <392024.c2745258462@nixpkgs.nixlore.dev>
In-Reply-To: <392024@nixpkgs.nixlore.dev>
References: <392024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392024#issuecomment-2745258462
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a bug. This is just how Elixir/Erlang works. Simply run

```bash
$ mix local.hex
```

and it will fix this for you.

------

The reason this happens is that mix uses archives in order to provide you with some amount of functionality. One of these is the interface to hex, which is where you are seeing this error. And, at least by default, mix will install these archives globally.

What is happening is that you previously used a different version of Erlang in order to originally compile the hex archive. Now that you changed Erlang versions, you just need to recompile the package.

An alternative would be to install these archives per project to avoid this type of issue. You can specify the `MIX_ARCHIVES` environment variable to tell mix where to install these archives. The default location is `~/.mix/archives` (https://hexdocs.pm/mix/Mix.html#module-environment-variables).
