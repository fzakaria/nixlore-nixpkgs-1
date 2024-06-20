From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Thu, 20 Jun 2024 10:09:30 +0000
Message-ID: <315025.c2180308248@nixpkgs.nixlore.dev>
In-Reply-To: <315025@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#issuecomment-2180308248
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original program had a char path limit of 80 chars. Which was quickly an issue with the nix store paths of course.

I added a patch for it to work. This seems to be working fine on my machine.  
I'm trying to merge the patch upstream, but it may take months.

Notes:

- This is now DSSAT 4.8.2.12, I gave up on trying to have both 47 and 48 because of the path issue and not wanting to maintain both. This is likely fine. Package is then now called `dssat` only.

- I tried to directly use `patches = []` to apply the patch, but it wasn't working because github returns patch files in unix format, while the code is formatted with CLRF (windows devs it seems). Just trying to apply with `--binary` was only working after the patch file was unix2dos'ed.
