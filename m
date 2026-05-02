From: "d3v2a" <d3v2a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Sat, 02 May 2026 17:30:34 +0000
Message-ID: <422331.c4364353933@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-4364353933
X-GitHub-Login: d3v2a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a fresh install without explicitly configuring the greeter, I encountered this issue.

Once I configured the greeter, even setting it to the same default value, the problem went away.

This suggests the issue is not with the greeter itself, but with how LightDM behaves when the greeter is left at its implicit default vs. being explicitly declared in the configuration.

```nix
services.xserver.displayManager = {
  lightdm = {
    enable = true;
    greeters = {
      gtk.enable = true;
    };
  };
};
```
