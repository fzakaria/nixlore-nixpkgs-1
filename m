From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clevis: stage-1-init: /init: line 570: clevis: not found
Date: Thu, 20 Mar 2025 21:26:55 +0000
Message-ID: <389750.c2741698244@nixpkgs.nixlore.dev>
In-Reply-To: <389750@nixpkgs.nixlore.dev>
References: <389750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389750#issuecomment-2741698244
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am investigating this. First of all, as a fix you could switch to systemd initrd, it looks like clevis works correctly here.

My guess so far is that the executables hierarchy have been reorganized inside the clevis `bin` folder, and we are not copying stuff correctly in the initrd. I have not found the magic trick to fix the problem yet, though.
