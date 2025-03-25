From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Tue, 25 Mar 2025 13:18:24 +0000
Message-ID: <392471.c2751236044@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2751236044
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a nice PR but I am still unsure about moving the files to "non-generated" or to "utils/". Is it a problem to leave them where they are ? especially if you dont like the name either. I find `plugins/vim2nix` more meaningful than `plugins/non-generated/vim2nix`, generated things in nixpkgs are usually called "generated" so they are not by default.

This is moving a file that was missed in the last move to `non-generated` I didn't realize it was just used as the src for a plugin defintion in `overrides.nix`. 
I'm fine with renaming the folder, but it should still be grouped appropriately. The definition for `vim2nix` uses this folder as it's `src` attribute. 

![image](https://github.com/user-attachments/assets/ea2ec8b4-6d42-482b-8d9f-de53bd638ef9)

> Wont moving the updater conflict with #380691 ?

A file rename isn't a hard conflict to resolve, if it triggers a conflict. That's an entire rewrite anyways that has conflicts anytime we do any updates. This is just a minor file path change. Just wanted the folders to not feel cluttered and confusing when trying to find what you're looking for. I don't like the `nvim-treesitter` location too much either... but wasn't sure what bucket it fell into. 

I hoped it would help contributors if we tucked away some of the implementation details away from cluttering the `adding plugins` section of the file tree. 

![image](https://github.com/user-attachments/assets/dc80274b-6c12-4bff-92ae-c4db985d930e)
