From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Sat, 17 May 2025 06:12:00 +0000
Message-ID: <265438.c2888124426@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-2888124426
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a more ideal solution would be to include all of those tools as (maybe optional) dependencies of the Nix ranger package, and then patch ranger to directly call those tools by their full path. That will allow preserving the environment when running programs or sub-shells in ranger (and also not require the wrapper).
