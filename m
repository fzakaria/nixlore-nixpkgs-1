From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sun, 17 Nov 2024 02:31:05 +0000
Message-ID: <349360.c2480896442@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2480896442
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nothing is stopping us from also compressing the final vendor directory into a tarball, just like with `fetchCargoTarball`.
> Tarballs - obviously - take up less space, so ideally we would do this.

I don't think we should do that btw. Handling plain files is simpler and faster.

If you cared about space usage of intermediate build files etc. you should just use a filesystem that supports transparent compression. It's a >50% reduction in space usage on my Nix store with only zstd:1.  
You'd also simply GC if you need space anyways which would clean up this build-time dep in any case.

> The rebuilds of the vendor directories would not take much time, but the used up space would be a concern.

It's actually slightly worse for hydra/cache.nixos.org as it has to cache this for every system separately, so take everything here x4. And of course rebuilds, so multiply by ~20-30 per year.

For "home users" the same argument w.r.t. space use applies here though. 

Tis and the hydra issue could be remedied by unpacking the tarballs in the stable FOD format and them simply symlinking the actual sources into the unstable format. That way the "heavy-weight" ground truth data is in the FOD while the system- and python-specific derivations are just a light-weight translation layers. 
This might be something to consider for a V2.

This would also protect us against crates.io possibly changing their gzip implementation or version of downloaded tarballs. I don't know whether there is any "contract" around that. This has bitten us with GitHub tarballs before for instance.

> It would be great if we could tell hydra not to cache certain derivations.

That's not possible with the current implementation of nix remote builds AFAIK.
