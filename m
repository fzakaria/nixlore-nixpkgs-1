From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: fails to open Fatal Unhandled Exception
Date: Tue, 29 Jul 2025 15:07:59 +0000
Message-ID: <423343.c3132969486@nixpkgs.nixlore.dev>
In-Reply-To: <423343@nixpkgs.nixlore.dev>
References: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343#issuecomment-3132969486
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find....I did not see that arch forum.  I read the thread, and I agree it might be related. Fixing this in Nix packages is a bit trickier because the 'opt/picoscope/lib' directory is read-only. There is a 'post-install phase' that would allow the execstack command to run. Alternatively, patchelf seems to have a feature that will enable this flag to be set/cleared. 
Martin
