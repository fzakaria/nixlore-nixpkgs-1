From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver fails to build
Date: Thu, 30 Nov 2023 22:31:23 +0000
Message-ID: <271035.c1834663864@nixpkgs.nixlore.dev>
In-Reply-To: <271035@nixpkgs.nixlore.dev>
References: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035#issuecomment-1834663864
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that file comes back empty

Then that is likely the source of your problems, since the pkg-config is missing meson can't find the libva library and probably tried to build its own version, hence the cmake error.

I *believe* you can use the [verify/repair commands](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-store-repair) to get the correct files downloaded:

```console
nix store verify /nix/store/2i998dg8s8ab1y08ivi4rhgrrq9q1ijn-libva-2.20.0-dev
# sudo required because nix-daemon can't do repairs?
sudo nix store repair /nix/store/2i998dg8s8ab1y08ivi4rhgrrq9q1ijn-libva-2.20.0-dev
```

EDIT: consider running a verification on your store anyway: `nix store verify --all`
