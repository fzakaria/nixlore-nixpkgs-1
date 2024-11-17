From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sun, 17 Nov 2024 07:55:42 +0000
Message-ID: <349360.c2481008746@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2481008746
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tis and the hydra issue could be remedied by unpacking the tarballs in the stable FOD format and them simply symlinking the actual sources into the unstable format. That way the "heavy-weight" ground truth data is in the FOD while the system- and python-specific derivations are just a light-weight translation layers. 
> This might be something to consider for a V2.
> 
> This would also protect us against crates.io possibly changing their gzip implementation or version of downloaded tarballs. I don't know whether there is any "contract" around that. This has bitten us with GitHub tarballs before for instance.

The cargo tarballs downloaded are checksummed, so it should be fine.

I did not think of the symlinking option, seems like a promising idea. The unmodified stuff would be symlinks (non-git) and the normalized stuff would be just a copy (git with workspace stuff).

Though, yes, that would require unpacking in the fod, which I was afraid to do, but should be viable.
