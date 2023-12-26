From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Tue, 26 Dec 2023 12:19:40 +0000
Message-ID: <276050.c1869505461@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1869505461
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update scripts are expected to modify nixpkgs code. For example r-ryantm will run it and then expect to be able to create a PR based on the changes. So better leave it out.
> 
> You can look at other scripts, there are helper command lines available for modifying hashes. Otherwise you can just replace the entire block of code that you generate. Or you can put the nix code into a single file which is imported and overwritten/managed entierly by the script (this would be the easiest and that's what some packages do).


Okay. So in order to make the script update Nixpkgs code I'd need to also implement the script to get "pubspecLockFile", "vendorHash", and "depsListFile". Which aren't needed in #263345, so it will just be extra work once it's merged.. 
And it also requires changing the structure of `pkgs/development/compilers/flutter/*` a bit to make it easier to replace/add Nix code from the script.

So because of that I think I'll wait on this PR until #263345 is merged. Then I'll continue working on this..
