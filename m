From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Tue, 23 Jan 2024 03:38:57 +0000
Message-ID: <278969.c1905238260@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1905238260
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it would be good to put NVIDIA CDI devices into nixos configuration directly. There is a good amount of logic that `nvidia-ctk cdi generate` is doing that we definitely don't want to replicate the complexity of managing in nix directly. I think doing this once at bootup is the right choice. This is what we are doing [here](https://github.com/anduril/jetpack-nixos/blob/23645d7e360d6158a91f514a63deea362493005d/modules/default.nix#L247) for example, granted that is for jetpack devices where it is a little bit easier to use CDI since the declaration of libraries and devices to passthrough to the container are declared in a CSV file, not auto-detected.
