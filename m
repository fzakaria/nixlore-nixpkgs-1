From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use rfc42 for nginx virtualhosts
Date: Sat, 12 Oct 2024 19:01:36 +0000
Message-ID: <346272.c2408662275@nixpkgs.nixlore.dev>
In-Reply-To: <346272@nixpkgs.nixlore.dev>
References: <346272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346272#issuecomment-2408662275
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, you are saying you want to use a different style of variables, but all of that needs backwards compatibility.

I used `lib.mkAliasOptionModuleMD` or `mkRenamedOptionModule` for that. That's what I used when migrating sshd.

> Your issue is really too unspecific to not result in a huge amount of discussion.

Maybe I am wrong because I dont know nginx much but in my experience across various modules, the freeform settings was a no-brainer: 
1. rename the options so that they fit the program name and not a nixpkgs made up name
2. add the `mkRenamedOptionModule` for backwards compatibility and voila

It can be done iteratively without having to change the full nginx module. My suggestion scoped it to the "location" part for instance.

> For instance, how would you model ...

same as currently. You dont have to remove the current options, just rename them and keep the hardcoded option if it's needed later. And the module already has `extraConfig` for everything that can not be translated by nix.
