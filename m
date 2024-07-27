From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Sat, 27 Jul 2024 00:18:27 +0000
Message-ID: <330066.c2253670382@nixpkgs.nixlore.dev>
In-Reply-To: <330066@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#issuecomment-2253670382
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the CI output, maybe printing the line in question would be wanted?
This would provide more context than just the affected line/col

As an example:

```
  [line 30, column 38 ~ line 30, column 45] sema-escaping-with: this variable comes from the scope outside of the `with` expression
    [line 5, column 2 ~ line 5, column 9] var-bind-to-this: variable will bind to this definition
```

would become
```
  [line 30, column 38 ~ line 30, column 45]
  `     maintainers = with maintainers; [ version ];`
  sema-escaping-with: this variable comes from the scope outside of the `with` expression

    [line 5, column 2 ~ line 5, column 9]
    `  version = "0.35.1";`
    var-bind-to-this: variable will bind to this definition
```
