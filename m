From: "d-eni-s" <d-eni-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf with nativeMessagingHosts
Date: Wed, 16 Apr 2025 10:21:35 +0000
Message-ID: <374882.c2809120825@nixpkgs.nixlore.dev>
In-Reply-To: <374882@nixpkgs.nixlore.dev>
References: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882#issuecomment-2809120825
X-GitHub-Login: d-eni-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `hasMozSystemDirPatch = true` solves this issue for me.
```nix
package = pkgs.librewolf.override {
  nativeMessagingHosts = with pkgs; [
     ...
  ];
  hasMozSystemDirPatch = true;
};
```
