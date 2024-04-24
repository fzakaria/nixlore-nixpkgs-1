From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 09:19:37 +0000
Message-ID: <305999.c2074490828@nixpkgs.nixlore.dev>
In-Reply-To: <305999@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#issuecomment-2074490828
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO the test shows (by it's sheer complexity), how ill-suited a verity protected root fs is for NixOS. We'd get the same (or better) security properties if we just protect the Nix store and use some form of impermanence for the root. The simplest form of impermanence would be a tmpfs. What I've already tested and which works remarkable well is to mount the Nix store under /usr/nix/store and then bind mount it to /nix/store. Then you can just use the systemd veritysetup-generator.

For desktops, or more volatile use-cases (say image-based Linux with A/B-boot), I agree that it's way too complex currently. But for immutable image-based servers, I think this isn't a problem. And for that, at least in my case, I just don't want a writable root at all. I want to specifically enable where I can write to (e.g. `/var`, ...) with a whitelist, instead of allowing everything. This way, I can take notice of the stuff that doesn't behave correctly more strictly.

> My biggest issue with this PR is that it's all very entangled with the root kernel command line parameter while it doesn't have to be and probably shouldn't be.

I agree more or less, but unfortunately, using `systemd-veritysetup-generator` with `roothash` doesn't work with that, as it's incompatible with the other `root` options. I think we might want to explore the other API I've mentioned above here.
