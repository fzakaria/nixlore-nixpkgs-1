From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Wed, 26 Mar 2025 17:36:19 +0000
Message-ID: <392918.c2755216505@nixpkgs.nixlore.dev>
In-Reply-To: <392918@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#issuecomment-2755216505
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the Meson thing we do currently is gross and that we probably shouldn’t do it (although in a sense it looking for the Meson file isn’t that different from it finding `package.nix` anyway…), but also agree that having one carved‐out exception is not super nice either. Is it just a matter of avoiding the file path prefixes for the builds for the subdirectories? To unblock things without tweaking the build files too much, it would be possible to drop the `dontCopyMeson` and just copy the rest of the files in addition for now, right?
