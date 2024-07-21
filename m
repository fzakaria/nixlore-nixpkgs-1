From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.14.0 -> 1.19.0
Date: Sun, 21 Jul 2024 20:34:52 +0000
Message-ID: <324665.c2241766529@nixpkgs.nixlore.dev>
In-Reply-To: <324665@nixpkgs.nixlore.dev>
References: <324665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324665#issuecomment-2241766529
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee thanks for investigating this further. It was valuable info for me.

I played around with this a bit more today and (with the help of Claude) I was able to find a fix!
It seems like adding these two environment variables fixes the tests.

This is what I had to add to make pass the tests.

```nix
  buildInputs = [ pkgs.glibcLocales ];

  LANG = "en_US.UTF-8";
  LOCALE_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
```

It make sense to me in a way, but I'm no C or Rust developer, so if there is a better way of achieving this feel free to chime in.
