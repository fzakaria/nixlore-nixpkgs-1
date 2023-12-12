From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `man` page of `GNU parallel`
Date: Tue, 12 Dec 2023 11:25:12 +0000
Message-ID: <273650.c1851849681@nixpkgs.nixlore.dev>
In-Reply-To: <273650@nixpkgs.nixlore.dev>
References: <273650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273650#issuecomment-1851849681
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amalgame21 oh, I'm sorry, I totally missed that you're trying to add it to `environment.systemPackages`, in that case you might want to check `documentation.enable` and `documentation.man.enable`. As far as I understand it, enabling those should *automatically* add the man-pages. They should be enabled by default but some modules/profiles may inadvertently disable this:

https://github.com/NixOS/nixpkgs/blob/c979d0efb4babbb00f8c52a27298804adc28355a/nixos/modules/profiles/minimal.nix#L11
