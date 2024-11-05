From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cassandra 3.X cqlsh not working
Date: Tue, 05 Nov 2024 09:10:18 +0000
Message-ID: <353779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353779
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cassandra 3's `cqlsh` uses [Python 2.7](https://cassandra.apache.org/doc/3.11/cassandra/getting_started/installing.html#prerequisites). So the change introduced in https://github.com/NixOS/nixpkgs/pull/335084 makes it impossible to run `cqlsh` for older Cassandra, as it passes explicitly Python 3.

### Steps To Reproduce

Enter the shell `nix shell nixpkgs#cassandra_3_11` and execute `cqlsh`
```shell
❯ cqlsh   
No appropriate python interpreter found.
```

### Expected behavior
`cqlsh` works.

### Additional context

Explicitly wrapping `cqlsh` like it was done before makes it work again. 
```nix
pkgs.symlinkJoin {
  name = "cqlsh";
  paths = [ pkgs.cassandra_3_11 ];
  nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

  postBuild = ''
    wrapProgram $out/bin/cqlsh --prefix PATH : ${pkgs.python27}/bin
  '';
}
``` 

### Proposed solution
1. Replace `python311Packages` with `pythonPackages` in https://github.com/NixOS/nixpkgs/blob/c172738191ae3a822e41ebce48cee0f120b4565a/pkgs/servers/nosql/cassandra/generic.nix#L4
2. Pass `pythonPackages = pkgs.python311Packages` in https://github.com/NixOS/nixpkgs/blob/71408df70fd5bfbc0e5fc3776a942e2b0b93dad6/pkgs/servers/nosql/cassandra/4.nix#L7
3. (Optional) Explicitly pass `pythonPackages = pkgs.python27Packages` in https://github.com/NixOS/nixpkgs/blob/c172738191ae3a822e41ebce48cee0f120b4565a/pkgs/servers/nosql/cassandra/3.0.nix#L6 and https://github.com/NixOS/nixpkgs/blob/c172738191ae3a822e41ebce48cee0f120b4565a/pkgs/servers/nosql/cassandra/3.11.nix#L6

I can work on the PR, I just need to make sure it's a viable solution.

### Notify maintainers
@pallix (introduced the change) @roberth (maintainer)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353779
