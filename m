From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beam_minimal.packages.erlang_27 requires building erlang_26
Date: Mon, 24 Jun 2024 13:02:52 +0000
Message-ID: <322168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322168
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `beam_minimal.packages.erlang_27` one must also build `erlang_26` for `ex_doc`. Since erlang 25 is the default, and none of these packages are cached, this means building two erlangs.

https://github.com/NixOS/nixpkgs/blob/e33ec60b884a7dd7d1fbdcf4cf9a86e1dacf6458/pkgs/top-level/beam-packages.nix#L34

```
❯ nix path-info .#beam_minimal.packages.erlang_27.erlang
these 7 derivations will be built:
  /nix/store/6ad5bcvmzfajwzj65xcf69b0f793bgfh-erlang-26.2.5.drv
  /nix/store/5b8k8h5h20sf1hmzz7lz6dq9b05br2wv-elixir-1.16.3.drv
  /nix/store/7nyaaavg9695z79kmwm2j1z2h85kq5gq-rebar3-3.23.0.drv
  /nix/store/l1s3sk0m1blp6id7rqzipm6258mr8b54-rebar-2.6.4.drv
  /nix/store/nih4whcbr00qsmnd9dwjb61mls2i1gig-hex-2.1.1.drv
  /nix/store/55jr8isnqnfalv5xm3qrh3x7km4617b5-ex_doc-0.32.1.drv
  /nix/store/z6c5nb9yf0rz8nx3v8ynp2l6hiv63c65-erlang-27.0.drv
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `pkgs.beam_minimal.packages.erlang_27.erlang`

### Expected behavior
Only one erlang, in this case 27, should be built and used.

@superherointj

As discussed in https://github.com/NixOS/nixpkgs/pull/313173

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322168
