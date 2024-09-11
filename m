From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 11 Sep 2024 14:42:26 +0000
Message-ID: <335631.c2343879782@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#issuecomment-2343879782
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your approach to reviewing? I usually go through these manually but 150 files is a fairly large chunk.

Cup of tea, slow scrolling, one file at a time. Since these ought to be purely additive other than the removal at the top, I look for:

1. Files on the left that have words in red (always an error)
2. On the right, `lib.` without a space in front (almost always an error)
3. On the right, `lib.somethingThatDoesntMakeSense` (after about 20 files the mind is quite good at recognizing "different!")

![IMG_8997](https://github.com/user-attachments/assets/342f8384-c726-4162-b765-abb81aee8362)

150 files takes me about 70 minutes. I comment "revert" on things to revert and move on immediately.
