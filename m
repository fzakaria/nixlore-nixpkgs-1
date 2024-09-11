From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1 -> 7.1.1
Date: Wed, 11 Sep 2024 07:58:22 +0000
Message-ID: <340523.c2342927347@nixpkgs.nixlore.dev>
In-Reply-To: <340523@nixpkgs.nixlore.dev>
References: <340523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340523#issuecomment-2342927347
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running the command, but still nix tries to build more than 400 packages (the number of builds needed with `nix build ...` even is identical to the result of my `nixpkgs-review ...` with the scope restricted to `texinfo`). I made a screenshot of the build tree and it shows that `texinfo` is in there twice.

![CleanShot 2024-09-11 at 09 06 04@2x](https://github.com/user-attachments/assets/926b156f-a945-498e-ae10-c7f56fff2e81)

The topmost one completed without issues. I let this run for one hour and the package `tzdata-2024b` failed with exit code 2 in the check phase. I do not know if this is related to this change or not, but I assume the latter.

Please let me know if there is a way to force nix to prevent rebuilding all of these packages and I will try it again 😄
