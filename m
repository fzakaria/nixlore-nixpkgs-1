From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Tue, 26 Dec 2023 11:59:40 +0000
Message-ID: <276050.c1869490571@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1869490571
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, currently the script outputs the updated Nix code to the terminal so whoever updates Flutter can copy and paste it to Nixpkgs code. So since the script doesn't automatically update Nixpkgs code for now, should I keep the line updateScript = ./update.py;, anyway? Or should I remove it until it can?

Update scripts are expected to modify nixpkgs code. For example r-ryantm will run it and then expect to be able to create a PR based on the changes. So better leave it out.

You can look at other scripts, there are helper command lines available for modifying hashes. Otherwise you can just replace the entire block of code that you generate. Or you can put the nix code into a single file which is imported and overwritten/managed entierly by the script (this would be the easiest and that's what some packages do).
