From: "so-lar-is" <so-lar-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine: cannot load libcuda.so.1
Date: Sun, 21 Apr 2024 08:19:18 +0000
Message-ID: <305688.c2067955247@nixpkgs.nixlore.dev>
In-Reply-To: <305688@nixpkgs.nixlore.dev>
References: <305688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305688#issuecomment-2067955247
X-GitHub-Login: so-lar-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to enable it via an override:
```
environment.systemPackages = with pkgs; [
  (unstable.sunshine.override { cudaSupport = true; })
];
```
