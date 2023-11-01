From: "cpnfeeny" <cpnfeeny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser is broken on some systems if vulkan support is enabled
Date: Wed, 01 Nov 2023 18:51:21 +0000
Message-ID: <264668.c1789480568@nixpkgs.nixlore.dev>
In-Reply-To: <264668@nixpkgs.nixlore.dev>
References: <264668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264668#issuecomment-1789480568
X-GitHub-Login: cpnfeeny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround in configuration.nix sorted it for me:

```
nixpkgs.config.packageOverrides = pkgs: {
    qutebrowser = pkgs.qutebrowser.override { enableVulkan = false; };
};
```
