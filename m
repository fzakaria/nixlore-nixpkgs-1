From: "BeatScherrer" <BeatScherrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Wed, 30 Jul 2025 13:21:53 +0000
Message-ID: <412324.c3136338290@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3136338290
X-GitHub-Login: BeatScherrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@BeatScherrer](https://github.com/BeatScherrer) good catch! thanks for the pointer, that's the real trigger; I can see an issue you opened almost a year ago: [89luca89/distrobox#1543](https://github.com/89luca89/distrobox/issues/1543).
> 
> I do wonder why `distrobox` in NixOS needs to mount '/nix'. In any case I think it should? work regardless, I'd have to dig a bit more to understand why this is breaking this way, but certainly your pointer is accurate [@BeatScherrer](https://github.com/BeatScherrer); thanks!

Well my workaround currently looks like:
```
distrobox create -i "${1}":latest --name "${1}" --additional-flags "--device=nvidia.com/gpu=all" --init \
  --volume /nix/store/81bcj7nzg3jh7044vrq3hsav3zmmg5kn-home-manager-files:/nix/store/81bcj7nzg3jh7044vrq3hsav3zmmg5kn-home-manager-files \
  --volume /nix/store/z7wqz2n5xsrlwcfqznj3z1wiydbmddhg-bashrc:/nix/store/z7wqz2n5xsrlwcfqznj3z1wiydbmddhg-bashrc \
  --volume /nix/store/ck08pd6snxmnbbfimsx6dm9shik12z1v-hm_bashrc_mt:/nix/store/ck08pd6snxmnbbfimsx6dm9shik12z1v-hm_bashrc_mt \
  --volume /nix/store/qd6x0fq8zqj66a802z0c8p64yl275zsq-hm_beat/.nix/modules/home-manager:/nix/store/qd6x0fq8zqj66a802z0c8p64yl275zsq-hm_beat/.nix/modules/home-manager \
  --volume /nix/store/g4mn0iswaaf4hsyssx10n489q9whhl28-blesh-0.4.0-devel3:/nix/store/g4mn0iswaaf4hsyssx10n489q9whhl28-blesh-0.4.0-devel3 \
  --volume /nix/store/zqn0nh2q8c81rf5z7gx3d87cl233yzdw-fzf-0.65.0:/nix/store/zqn0nh2q8c81rf5z7gx3d87cl233yzdw-fzf-0.65.0 \
  --volume /nix/store/qj6a7xr3knnl5wjs3rvr8ajbjkxbn32f-direnv-2.37.1:/nix/store/qj6a7xr3knnl5wjs3rvr8ajbjkxbn32f-direnv-2.37.1 \
  --volume /nix/store/iysbzdzrbz4mrg2i0klvpgqv70bkkyp9-hm_themes:/nix/store/iysbzdzrbz4mrg2i0klvpgqv70bkkyp9-hm_themes
```

which is an abomination that calls for `/nix/store` being mounted 😅.
