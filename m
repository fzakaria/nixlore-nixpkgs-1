From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 22 Dec 2024 15:58:45 +0000
Message-ID: <333545.r2519658343@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#pullrequestreview-2519658343
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'node-pre-gyp' missing
       at /home/ma27/Projects/nixpkgs/pkgs/servers/nextcloud/packages/apps/recognize.nix:100:17:
           99|     nodejs
          100|     nodejs.pkgs.node-pre-gyp
             |                 ^
          101|     nodejs.pkgs.node-gyp
```

I'm sorry that it takes a while until I get to things sometimes, but did nobody even bother to evaluate this against latest master before merging?

EDIT: OK to be fair, this is a deprecated alias which makes me wonder why CI didn't complain. My money is on missing `recurseIntoAttrs` somewhere. But still, this needs to change.
