From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc-ut: package ut dictionary
Date: Sat, 16 Mar 2024 06:48:19 +0000
Message-ID: <296035.c2001878291@nixpkgs.nixlore.dev>
In-Reply-To: <296035@nixpkgs.nixlore.dev>
References: <296035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296035#issuecomment-2001878291
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Programmerino Can you implement it in some way like this?
1. Put all the dictionary files in a separate file, Something like `dictionary.nix`. And make every dictionary a derivation with a single dictionary file as an output. (Maybe using something like fetchzip)
2. In default.nix, make a for loop and concat all the files and maybe some post-processing if needed.
3. Replace one of the dictionaries (`dictionary00.txt`?) with the newly created file.

I think this should make this easier to maintain. 
@gebner @ericsagnes Let me know if there's a better way.
