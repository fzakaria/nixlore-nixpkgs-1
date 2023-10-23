From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 16:49:25 +0000
Message-ID: <262731.c1775607800@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1775607800
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think fundamentally we are agreeing. 

Maybe this will help clear this up: We ARE using the module system for merging but we are also giving the user the option to control the filename. Nothing stops the user from declaring `01-nixos.conf` or `00-a-nixos.conf` (which would be sorted even above the `tmpfiles.rules`) for ALL their rules. There is merging, but only within one file (so the same as `tmpfiles.rules`).
