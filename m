From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bs-manager: Can't install mods
Date: Sun, 30 Mar 2025 03:46:29 +0000
Message-ID: <393255.c2764368618@nixpkgs.nixlore.dev>
In-Reply-To: <393255@nixpkgs.nixlore.dev>
References: <393255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393255#issuecomment-2764368618
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've finally figured out the issue. My options are either wrap the entire program in an FHS environment or b) work with the linux maintainer for BSM to get this section running properly. I have identified that when BSIPA is run, BSM is directly calling the proton wine64 binary. This could easily be mitigated by adding a check for nixos and then using the system wine environment, that would let me include wine64 as a runtime requirement in the nixos package. The other option for BSM itself is they do the same thing as with launching Beat Saber, run it through steam run. I'm already talking to Silentrald about this.

For now if you want to install BSIPA into a brand new instance, you'll just have to run BSM under `steam-run`, otherwise the rest of the application works fine without it.
