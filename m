From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Compile in support for all current ROCm cards
Date: Fri, 05 Jan 2024 16:15:39 +0000
Message-ID: <277981.c1878922308@nixpkgs.nixlore.dev>
In-Reply-To: <277981@nixpkgs.nixlore.dev>
References: <277981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277981#issuecomment-1878922308
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to comment for posterity: if someone using this hits a nix error like the one below, the solution is to update nixpkgs. (The `rocmSupport` config attribute is a relatively recent addition.)
```
       error: attribute 'rocmSupport' missing

       at /nix/store/b84plf9ixqp54a8bjkixbsbkzkszjvsw-source/.devops/nix/package.nix:27:13:

           26|   useOpenCL ? false,
           27|   useRocm ? config.rocmSupport,
             |             ^
           28|   llamaVersion ? "0.0.0", # Arbitrary version, substituted by the flake
warning: unknown setting 'rocmSupport'
```
