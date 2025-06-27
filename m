From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaphor: fix and standardize schema path
Date: Fri, 27 Jun 2025 05:09:08 +0000
Message-ID: <420165.c3011690046@nixpkgs.nixlore.dev>
In-Reply-To: <420165@nixpkgs.nixlore.dev>
References: <420165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420165#issuecomment-3011690046
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow I just confirmed this in the repl, now I know it does work like that. I've started to use the REPL a lot more since this is very helpful to know. 

```
 nix-repl> a = gaphor.overrideAttrs (final: prev: { pname = "gaphor-custom"; })
-> a = gaphor.overrideAttrs (final: prev: { pname = "gaphor-custom"; })
 
nix-repl>  a
-> «derivation /nix/store/11xvdxywax3jzyvlipzrpz1xihg3s1xj-gaphor-custom-3.1.0.drv»

nix-repl> a.pname
-> "gaphor-custom"

nix-repl> a.GSCHEMA_PATH
"/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/gsettings-schemas/gaphor-3.1.0/glib-2.0/schemas"
```
