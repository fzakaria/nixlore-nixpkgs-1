From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Wed, 23 Apr 2025 12:26:32 +0000
Message-ID: <398857.r2787111462@nixpkgs.nixlore.dev>
In-Reply-To: <398857@nixpkgs.nixlore.dev>
References: <398857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398857#pullrequestreview-2787111462
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this change overall.
My only problem is now that i don't understand how to see if all builtins are re-exported
And that they are exported into different attribute sets within lib. (Not that this is a problem this PR should bother for now, because it existed before as well)

Maybe we can add some manifest in a later PR:
I.e

```
builtins_map = {
     "lib.attrsets": [
        mapAttrs
        ....
     ];
     "lib.lists: [ ]
}
```

Not sure about the format. Just to keep the locality of behavior and also add a check that we re-export all the builtins.
