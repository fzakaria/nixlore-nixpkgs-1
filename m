From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goxlr-utility desktop entry starts daemon instead of opening utility
Date: Wed, 31 Jul 2024 15:21:44 +0000
Message-ID: <331319.c2260781077@nixpkgs.nixlore.dev>
In-Reply-To: <331319@nixpkgs.nixlore.dev>
References: <331319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331319#issuecomment-2260781077
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who would like this behaviour as a workaround or if this issue is closed as unplanned:
```nix
pkgs.goxlr-utility.overrideAttrs (oldAttrs: {
  postInstall = builtins.replaceStrings ["--replace goxlr-launcher goxlr-daemon"] [""] oldAttrs.postInstall;
});
```
