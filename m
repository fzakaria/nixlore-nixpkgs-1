From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove all empty lambda formals
Date: Fri, 26 Apr 2024 11:41:51 +0000
Message-ID: <306955.c2079222472@nixpkgs.nixlore.dev>
In-Reply-To: <306955@nixpkgs.nixlore.dev>
References: <306955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306955#issuecomment-2079222472
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we want trailing commas on every line in multiline expressions, otherwise the line without the comma becomes a part of the diff when an argument is added.

For example,

```nix
{
  a, 
  b,
}:
```

to 

```nix
{
  a,
  b,
  c,
}
```

Is a one-line diff, but 

```nix
{
  a,
  b
}
```

to 

```
{
  a,
  b,
  c
}
```

is a two line diff, because the comma needs to be added to `b`.
