From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/documentation: meta.doc for custom modules does not work anymore
Date: Sat, 31 May 2025 16:09:31 +0000
Message-ID: <412451.c2925382266@nixpkgs.nixlore.dev>
In-Reply-To: <412451@nixpkgs.nixlore.dev>
References: <412451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412451#issuecomment-2925382266
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for raising the issue. Indeed, that's a challenging one.

**How can we differentiate in-tree module (from `nixpkgs`) and out-tree module (e.g. in the flake example) ?**

- Modules are merged without consideration about their origin ([code](https://github.com/NixOS/nixpkgs/blob/master/flake.nix#L74));
- Another insertion point is [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/default.nix#L108), we can print the filenames from the modules. The first path is the nix module path, in the example, the module is declared in `flake.nix`.  However, we can trick the path to be wherever we want (*e.g.* in a folder in the flake repo named `nixos/modules/downstream/default.nix`). **So no strong guaranties here either.**
```
trace: ----
/nix/store/55xyxwj26i8xawbq61kqznzf6mwkcamd-source/flake.nix
/nix/store/nvcah5kv0vj6chmhv3q3azwqrkbbw1cd-test.md
----
trace: ----
/nix/store/55xyxwj26i8xawbq61kqznzf6mwkcamd-source/nixos/modules/services/x11/desktop-managers/pantheon.nix
/nix/store/9vqpq87c2jv40r3rc1nmrdkylrkfxnvy-pantheon.md
----
```

**Possible solutions:**
- One solution I can think of for now is to add an attribute such as `meta.doc.extra-redirects = "redirects.json"`, and make `nix-renders-doc` able to handle multiple redirect files, or do the merging in `nixos/doc/manual/default.nix`
- Another solution is to add a top-level parameter to disable redirect [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/default.nix#L1-L11), so that the   `manualHTML` can be overridden with, for instance, `disable-redirect = true;`
