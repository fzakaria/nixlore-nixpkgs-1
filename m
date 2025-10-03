From: "moritz-meier" <moritz-meier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: bind /nix as read-write
Date: Fri, 03 Oct 2025 14:24:13 +0000
Message-ID: <381032.c3365896541@nixpkgs.nixlore.dev>
In-Reply-To: <381032@nixpkgs.nixlore.dev>
References: <381032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381032#issuecomment-3365896541
X-GitHub-Login: moritz-meier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, i see. thanks. Then it makes sense that `/nix/store` is mounted `read-only` by default. 

I also stumbled upon `extraBwrapArgs`. With `extraBwrapArgs = [ "--bind $out $out" ];` i can write to `$out` in the FHS.
