From: "benedikt-weyer" <benedikt-weyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: segfaults on launch
Date: Wed, 25 Jun 2025 18:38:44 +0000
Message-ID: <410805.c3005776523@nixpkgs.nixlore.dev>
In-Reply-To: <410805@nixpkgs.nixlore.dev>
References: <410805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410805#issuecomment-3005776523
X-GitHub-Login: benedikt-weyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also works, when having a 24.11 packages input (pkgs is unstable or 25.05): 
```nix
home.packages = with pkgs; [
  (bitwig-studio.override {
      bitwig-studio-unwrapped = bitwig-studio5-unwrapped.override {
        vulkan-loader = pkgs-24-11.vulkan-loader;
      };
   })
];
