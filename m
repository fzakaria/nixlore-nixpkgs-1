From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 04 Jun 2024 02:02:50 +0000
Message-ID: <268378.rc1625236935@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1617940236@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1617940236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1625236935
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/fetch-model.nix b/pkgs/by-name/co/comfyui/fetch-model.nix

I neglected to document this, and will do so next chance I get to do some work on it.  ComfyUI cares about the file names - particularly the extensions.  It goes off of that to know how to handle the file.  When doing a pure `fetchurl` on the file, Nix was storing the file with its name being the hash.  Much of the model handling is about that, but also to leave files in your store that you could have some idea what they were about.  I also noted that needing some sort of auth token was frequently required for a lot of models in various places, so that's where the `bearerFile` stuff comes in.

I'm not particularly attached to the approach, and it's possible I've missed some handy helpers or patterns in the process.  It's also possible my findings were due to some bungle that I've fixed along the way.
